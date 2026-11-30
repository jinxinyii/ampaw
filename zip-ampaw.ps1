# Zips the Ampaw project (without build junk) so it can be sent to Claude.
# Usage: right-click > Run with PowerShell, or run zip-ampaw.bat
param(
    [string]$Source = "C:\xampp\htdocs\ampaw",
    [string]$Output = "$env:USERPROFILE\Desktop\ampaw.zip"
)

if (-not (Test-Path $Source)) {
    Write-Host "Folder not found: $Source" -ForegroundColor Red
    exit 1
}

$temp = Join-Path $env:TEMP "ampaw_zip_staging"
if (Test-Path $temp) { Remove-Item $temp -Recurse -Force }
New-Item -ItemType Directory -Path $temp | Out-Null

# Copy everything except heavy generated folders
$excludeDirs = @("build", ".dart_tool", ".gradle", ".idea", ".git", "Pods", "node_modules")
robocopy $Source $temp /E /XD $excludeDirs /XF "*.iml" "local.properties" /NFL /NDL /NJH /NJS /NP | Out-Null

if (Test-Path $Output) { Remove-Item $Output -Force }
Compress-Archive -Path "$temp\*" -DestinationPath $Output -Force
Remove-Item $temp -Recurse -Force

$size = [math]::Round((Get-Item $Output).Length / 1KB, 1)
Write-Host "Done! Created $Output ($size KB)" -ForegroundColor Green
Write-Host "Attach that file in the chat."
