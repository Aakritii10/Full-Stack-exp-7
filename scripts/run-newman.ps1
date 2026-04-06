$ErrorActionPreference = 'Stop'

# Ensures local server is reachable
$baseUrl = if ($env:BASE_URL) { $env:BASE_URL } else { 'http://localhost:8080' }

$collection = Join-Path $PSScriptRoot '..\postman\Exp-7-RBAC.postman_collection.json'
$environment = Join-Path $PSScriptRoot '..\postman\Exp-7-RBAC.postman_environment.json'
$outDir = Join-Path $PSScriptRoot '..\reports'

New-Item -ItemType Directory -Force -Path $outDir | Out-Null

$timestamp = Get-Date -Format 'yyyyMMdd-HHmmss'
$html = Join-Path $outDir "newman-report-$timestamp.html"

Write-Host "Running Newman against $baseUrl" -ForegroundColor Cyan

# Run newman + html reporter on-demand (no package.json needed)
# htmlextra produces a single HTML file which is easy to screenshot
$newmanArgs = @(
  'run', $collection,
  '-e', $environment,
  '--env-var', "baseUrl=$baseUrl",
  '-r', 'cli,htmlextra',
  '--reporter-htmlextra-export', $html,
  '--reporter-htmlextra-title', 'Experiment 7 - RBAC Report',
  '--reporter-htmlextra-browserTitle', 'Exp-7 RBAC',
  '--reporter-htmlextra-showOnlyFails', 'false',
  '--reporter-htmlextra-skipSensitiveData', 'true'
)

npx -y -p newman@6.2.1 -p newman-reporter-htmlextra@1.23.1 newman @newmanArgs

Write-Host "\nReport generated:" -NoNewline
Write-Host " $html" -ForegroundColor Green
Write-Host "Open it in a browser and take your screenshots." -ForegroundColor Yellow
