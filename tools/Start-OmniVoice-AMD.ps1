param(
    [int]$Port = 7860,
    [string]$BindAddress = "127.0.0.1",
    [switch]$NoBrowser,
    [switch]$NoASR
)

$ErrorActionPreference = "Stop"
Set-StrictMode -Version Latest

$workspaceRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$repoRoot = Join-Path $workspaceRoot "OmniVoice-upstream"
$venvRoot = Join-Path $repoRoot ".venv-rocm312"
$pythonExe = Join-Path $venvRoot "Scripts\python.exe"
$url = "http://$BindAddress`:$Port"

function Write-Section {
    param([string]$Message)
    Write-Host ""
    Write-Host "== $Message ==" -ForegroundColor Cyan
}

function Assert-Path {
    param(
        [string]$Path,
        [string]$Message
    )

    if (-not (Test-Path -LiteralPath $Path)) {
        throw $Message
    }
}

function Find-Python312 {
    $pyLauncher = Get-Command py -ErrorAction SilentlyContinue
    if ($pyLauncher) {
        try {
            $detected = (& py -3.12 -c "import sys; print(sys.executable)" 2>$null).Trim()
            if ($LASTEXITCODE -eq 0 -and $detected) {
                return $detected
            }
        }
        catch {
        }
    }

    $candidates = @(
        "C:\Users\Alano\AppData\Local\Programs\Python\Python312\python.exe",
        "C:\Program Files\Python312\python.exe"
    )

    foreach ($candidate in $candidates) {
        if (Test-Path -LiteralPath $candidate) {
            return $candidate
        }
    }

    throw "Python 3.12 nao foi encontrado. Instale o Python 3.12 e execute o script novamente."
}

function Test-LocalPort {
    param(
        [string]$ComputerName,
        [int]$PortNumber
    )

    $client = New-Object System.Net.Sockets.TcpClient
    try {
        $async = $client.BeginConnect($ComputerName, $PortNumber, $null, $null)
        $completed = $async.AsyncWaitHandle.WaitOne(500)
        if (-not $completed) {
            return $false
        }
        $client.EndConnect($async) | Out-Null
        return $true
    }
    catch {
        return $false
    }
    finally {
        $client.Dispose()
    }
}

function Test-EnvironmentReady {
    if (-not (Test-Path -LiteralPath $pythonExe)) {
        return $false
    }

    & $pythonExe -c "import torch, gradio, omnivoice; print(torch.__version__)" *> $null
    return $LASTEXITCODE -eq 0
}

function Initialize-Environment {
    Write-Section "Preparando ambiente Python"

    $python312 = Find-Python312

    if (-not (Test-Path -LiteralPath $venvRoot)) {
        Write-Host "Criando venv em $venvRoot"
        & $python312 -m venv $venvRoot
    }

    Assert-Path $pythonExe "A venv foi criada, mas o python interno nao foi encontrado."

    Write-Host "Atualizando pip"
    & $pythonExe -m pip install --upgrade pip

    Write-Host "Validando stack ROCm existente"
    & $pythonExe -c "import torch, torchaudio, torchvision; print(torch.__version__); print(torch.cuda.is_available())"
    if ($LASTEXITCODE -ne 0) {
        throw "A venv existe, mas a stack ROCm/PyTorch nao esta pronta. Recrie ou reinstale o ambiente AMD antes de usar este script."
    }

    Write-Host "Garantindo dependencias do OmniVoice"
    & $pythonExe -m pip install --no-cache-dir "transformers>=5.3.0" accelerate pydub gradio tensorboardX webdataset soundfile librosa

    Push-Location $repoRoot
    try {
        Write-Host "Instalando OmniVoice em modo editavel"
        & $pythonExe -m pip install -e . --no-deps
    }
    finally {
        Pop-Location
    }
}

Assert-Path $repoRoot "Repositorio OmniVoice-upstream nao encontrado em $repoRoot"

if (-not (Test-EnvironmentReady)) {
    Initialize-Environment
}

if (-not (Test-EnvironmentReady)) {
    throw "O ambiente nao ficou utilizavel apos a inicializacao."
}

if (Test-LocalPort -ComputerName $BindAddress -PortNumber $Port) {
    throw "A porta $Port ja esta em uso em $BindAddress. Escolha outra porta com -Port."
}

$env:TORCH_ROCM_AOTRITON_ENABLE_EXPERIMENTAL = "1"
$env:PYTHONUNBUFFERED = "1"
$env:GRADIO_ANALYTICS_ENABLED = "False"

$browserJob = $null
if (-not $NoBrowser) {
    $browserJob = Start-Job -ArgumentList $BindAddress, $Port, $url -ScriptBlock {
        param($JobHost, $JobPort, $JobUrl)

        function Test-Port {
            param([string]$ComputerName, [int]$PortNumber)

            $client = New-Object System.Net.Sockets.TcpClient
            try {
                $async = $client.BeginConnect($ComputerName, $PortNumber, $null, $null)
                $completed = $async.AsyncWaitHandle.WaitOne(500)
                if (-not $completed) {
                    return $false
                }
                $client.EndConnect($async) | Out-Null
                return $true
            }
            catch {
                return $false
            }
            finally {
                $client.Dispose()
            }
        }

        for ($i = 0; $i -lt 300; $i++) {
            if (Test-Port -ComputerName $JobHost -PortNumber $JobPort) {
                Start-Process $JobUrl
                break
            }
            Start-Sleep -Seconds 1
        }
    }
}

Write-Section "Subindo OmniVoice"
Write-Host "Repositorio : $repoRoot"
Write-Host "Python     : $pythonExe"
Write-Host "Frontend   : $url"
Write-Host "GPU        : AMD / ROCm"
Write-Host ""
Write-Host "Para encerrar, feche esta janela ou pressione Ctrl+C." -ForegroundColor Yellow

Push-Location $repoRoot
try {
    $demoArgs = @(
        "-m", "omnivoice.cli.demo",
        "--model", "k2-fsa/OmniVoice",
        "--device", "cuda",
        "--ip", $BindAddress,
        "--port", "$Port"
    )

    if ($NoASR) {
        $demoArgs += "--no-asr"
    }

    & $pythonExe @demoArgs
}
finally {
    Pop-Location

    if ($browserJob) {
        try {
            Receive-Job $browserJob -Keep | Out-Null
        }
        catch {
        }
        Remove-Job $browserJob -Force -ErrorAction SilentlyContinue
    }
}
