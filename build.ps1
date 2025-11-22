param([string]$csv = "data/transactions.csv")
$ErrorActionPreference = "Stop"
New-Item -ItemType Directory -Force -Path "bin" | Out-Null
cobc -x -free "src/main.cbl" "src/reports.cbl" -o "bin/finance.exe"
Write-Host "Build OK"
Write-Host "Run: bin\finance.exe $csv"
