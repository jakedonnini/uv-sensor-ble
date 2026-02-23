# UV Sensor BLE Project - SDK Path Configuration Script (V2)
# Simplified version with better error handling

param(
    [string]$SDKPath = "C:\Users\jaked\Documents\UV Sensor\MPU\SDK_6.0.16.1144\DA145xx_SDK\6.0.16.1144"
)

$ProjectDir = Split-Path -Parent $MyInvocation.MyCommandPath
$ProjectFile = Join-Path $ProjectDir "firmware\Keil_5\ble_app_peripheral.uvprojx"

Write-Host "=== UV Sensor BLE Project Setup ===" -ForegroundColor Cyan
Write-Host "Project directory: $ProjectDir"
Write-Host "Project file: $ProjectFile"
Write-Host "SDK path: $SDKPath`n"

# Validate paths
if (-not (Test-Path $ProjectFile)) {
    Write-Host "ERROR: Project file not found!" -ForegroundColor Red
    Write-Host "Expected at: $ProjectFile"
    exit 1
}

if (-not (Test-Path $SDKPath)) {
    Write-Host "ERROR: SDK path not found!" -ForegroundColor Red
    Write-Host "Expected at: $SDKPath"
    exit 1
}

try {
    # Read file as plain text first (avoids encoding issues)
    Write-Host "Reading project file..." -ForegroundColor Yellow
    $Content = [System.IO.File]::ReadAllText($ProjectFile)
    Write-Host "File read: $('{0:N0}' -f $Content.Length) characters" -ForegroundColor Green
    
    # Count relative paths before replacement
    $Before = ([regex]'\.\\\.\.\\\.\.\\\.\.\\\.\.\\\.\.\\sdk\\').Matches($Content).Count
    Write-Host "Found $Before relative path references" -ForegroundColor Green
    
    # Replace relative paths with absolute
    $Content = $Content -replace [regex]::Escape(".\..\..\..\..\..\sdk\"), "$SDKPath\sdk\"
    
    # Count to verify
    $After = ([regex]'\.\\\.\.\\\.\.\\\.\.\\\.\.\\\.\.\\sdk\\').Matches($Content).Count
    Write-Host "Remaining relative paths: $After" -ForegroundColor Green
    
    # Write back
    Write-Host "Saving project file..." -ForegroundColor Yellow
    [System.IO.File]::WriteAllText($ProjectFile, $Content, [System.Text.Encoding]::UTF8)
    
    Write-Host "`n=== SUCCESS ===" -ForegroundColor Green
    Write-Host "Project paths updated successfully!"
    Write-Host "Replacements made: $($Before - $After)" -ForegroundColor Green
    Write-Host "`nNext steps:"
    Write-Host "1. Open firmware/Keil_5/ble_app_peripheral.uvprojx in Keil µVision"
    Write-Host "2. Press F7 to build the project"
    Write-Host "3. Check for any remaining errors" -ForegroundColor Cyan
    
} catch {
    Write-Host "`nERROR: Failed to process file" -ForegroundColor Red
    Write-Host "Details: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host "Stack: $($_.ScriptStackTrace)" -ForegroundColor Red
    exit 1
}
