# Author: Ilhan Turan - https://ilhanturan.fr
# Installs the GNM capture engine: a Python 3.12 environment with GNM Prediction, every package pinned by version
# and sha256 (requirements.txt next to this script). Needs Internet, about 2.6 GB on disk, and nothing else:
# uv, which fetches Python, is itself downloaded and checked when it is not already installed.
#   Right click > Run with PowerShell,  or:  powershell -ExecutionPolicy Bypass -File install.ps1 [-Root <folder>]
param([string]$Root = (Join-Path $env:USERPROFILE '.gnm_maya'))
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'

$UvVersion = '0.11.29'
$UvSha256 = 'a047d55651bc3e0ca24595b25ec4cfcb10f9dca9fb56514e661269b37d4fae68'
$Python = '3.12.11'
$Here = Split-Path -Parent $MyInvocation.MyCommand.Path
$Requirements = Join-Path $Here 'requirements.txt'
$Venv = Join-Path $Root 'venv'

function Step($text) { Write-Output "GNM_STAGE $text" }

New-Item -ItemType Directory -Force -Path $Root | Out-Null

# uv: the pinned release, checked against its sha256
$Uv = Join-Path $Root "uv\$UvVersion\uv.exe"
if (-not (Test-Path $Uv)) {
    Step "Downloading uv $UvVersion"
    $zip = Join-Path $Root 'uv.zip'
    Invoke-WebRequest -UseBasicParsing -Uri "https://github.com/astral-sh/uv/releases/download/$UvVersion/uv-x86_64-pc-windows-msvc.zip" -OutFile $zip
    $got = (Get-FileHash -Algorithm SHA256 $zip).Hash.ToLower()
    if ($got -ne $UvSha256) { Remove-Item $zip; throw "uv download corrupted (sha256 $got)" }
    Expand-Archive -Force -Path $zip -DestinationPath (Split-Path $Uv)
    Remove-Item $zip
}

# Python and the environment stay inside $Root: removing that folder uninstalls everything
$env:UV_PYTHON_INSTALL_DIR = Join-Path $Root 'python'
$env:UV_CACHE_DIR = Join-Path $Root 'uv_cache'
Step "Installing Python $Python"
& $Uv python install $Python
if ($LASTEXITCODE) { throw "Python $Python could not be installed" }

Step 'Creating the engine environment'
if (Test-Path $Venv) { Remove-Item -Recurse -Force $Venv }
& $Uv venv --python $Python $Venv
if ($LASTEXITCODE) { throw 'The environment could not be created' }

Step 'Installing GNM Prediction (about 1 GB to download)'
& $Uv pip install --python (Join-Path $Venv 'Scripts\python.exe') --require-hashes --no-deps -r $Requirements
if ($LASTEXITCODE) { throw 'The packages could not be installed' }

& (Join-Path $Venv 'Scripts\python.exe') -c "import gnm.prediction, jax; print('GNM engine ready, jax', jax.__version__)"
if ($LASTEXITCODE) { throw 'The engine does not start' }
Remove-Item -Recurse -Force $env:UV_CACHE_DIR -ErrorAction SilentlyContinue
Step 'GNM engine installed'
