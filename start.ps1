param(
    [Parameter(ValueFromRemainingArguments=$true)]
    [string[]]$Services
)

$RootDir = Split-Path -Parent $MyInvocation.MyCommand.Path

function Start-Backend {
    Write-Host "=> Demarrage backend..." -ForegroundColor Green
    $p = Start-Process pwsh -ArgumentList "-NoExit", "-Command", "cd '$($RootDir)\backend'; uv run uvicorn main:app --reload" -PassThru
    return $p
}

function Start-Frontend {
    Write-Host "=> Demarrage frontend..." -ForegroundColor Green
    $p = Start-Process pwsh -ArgumentList "-NoExit", "-Command", "cd '$($RootDir)\frontend'; npm run dev" -PassThru
    return $p
}

function Show-Help {
    @"
Ticketo Launcher

Usage: .\start.ps1 [service]

Services:
  backend      - Lance FastAPI (http://localhost:8000)
  frontend     - Lance Vue (http://localhost:5173)
  all          - Lance backend et frontend (default)

Examples:
  .\start.ps1
  .\start.ps1 backend
  .\start.ps1 frontend
"@
}

# Valeur par défaut: tout
if ($Services.Count -eq 0) {
    $Services = @("all")
}

$service = $Services[0].ToLower()

switch ($service) {
    "backend" {
        Start-Backend | Wait-Process
    }
    "frontend" {
        Start-Frontend | Wait-Process
    }
    "all" {
        $backendProcess = Start-Backend
        Start-Sleep -Milliseconds 500
        $frontendProcess = Start-Frontend
        
        Write-Host ""
        Write-Host "Appuyez sur Ctrl+C pour arreter les services...`n" -ForegroundColor Yellow
        
        try {
            $backendProcess | Wait-Process -ErrorAction SilentlyContinue
        }
        catch {}
    }
    default {
        Show-Help
    }
}
