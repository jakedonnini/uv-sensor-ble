# UV Sensor BLE Project - SDK Path Configuration Script (V3)
# Direct path version - uses file I/O instead of XML parsing

$ProjectFile = "C:\Users\jaked\Documents\UV Sensor\uv-sensor-ble\firmware\Keil_5\ble_app_peripheral.uvprojx"
$SDKPath = "C:\Users\jaked\Documents\UV Sensor\MPU\SDK_6.0.16.1144\DA145xx_SDK\6.0.16.1144"

Write-Host "=== UV Sensor BLE Project Setup ===" -ForegroundColor Cyan
Write-Host "Project file: $ProjectFile"
Write-Host "SDK path: $SDKPath`n"

# Validate paths
if (-not (Test-Path $ProjectFile)) {
    Write-Host "ERROR: Project file not found!" -ForegroundColor Red
    Write-Host "Expected: $ProjectFile"
    exit 1
}

if (-not (Test-Path $SDKPath)) {
    Write-Host "ERROR: SDK path not found!" -ForegroundColor Red
    Write-Host "Expected: $SDKPath"
    exit 1
}

try {
    # Read file using UTF8 encoding
    Write-Host "Reading project file..." -ForegroundColor Yellow
    $Content = [System.IO.File]::ReadAllText($ProjectFile, [System.Text.Encoding]::UTF8)
    Write-Host "File read: $('{0:N0}' -f $Content.Length) characters" -ForegroundColor Green
    
    # Save original for comparison
    $OriginalContent = $Content
    
    # Replace relative SDK paths with absolute paths
    # Pattern 1: 6-level relative path (..\..\..\..\..\..\\sdk\)
    $Content = $Content -replace '\.\\\.\.\\\.\.\\\.\.\\\.\.\\\.\.\\sdk\\', "$SDKPath\sdk\"
    $Content = $Content -replace '\.\.\..\..\..\..\..\..\sdk\\', "$SDKPath\sdk\"
    
    # Pattern 2: DA14531 mixed relative path (..\..\..\MPU\SDK_6.0.16.1144\...)
    $Content = $Content -replace '\.\\\.\.\\\.\.\\MPU\\SDK_6\.0\.16\.1144\\DA145xx_SDK\\6\.0\.16\.1144\\', "$SDKPath\"
    $Content = $Content -replace '\.\.\..\..\..\\MPU\\SDK_6\.0\.16\.1144\\DA145xx_SDK\\6\.0\.16\.1144\\', "$SDKPath\"
    
    # Check if anything changed
    if ($OriginalContent -ne $Content) {
        Write-Host "Relative paths found and updated" -ForegroundColor Green
    } else {
        Write-Host "No relative paths found (already using absolute paths?)" -ForegroundColor Yellow
    }
    
    # Write back with UTF8 encoding (no BOM)
    Write-Host "Saving project file..." -ForegroundColor Yellow
    $Encoding = New-Object System.Text.UTF8Encoding($false)
    [System.IO.File]::WriteAllText($ProjectFile, $Content, $Encoding)
    
    Write-Host "`n=== SUCCESS ===" -ForegroundColor Green
    Write-Host "Project file updated successfully!" -ForegroundColor Green
    Write-Host "SDK path configured: $SDKPath" -ForegroundColor Green
    Write-Host "`nNext steps:"
    Write-Host "1. Open firmware/Keil_5/ble_app_peripheral.uvprojx in Keil µVision"
    Write-Host "2. Press F7 to build the project"
    Write-Host "3. Check the output for any remaining errors" -ForegroundColor Cyan
    
} catch {
    Write-Host "`nERROR: Failed to process file" -ForegroundColor Red
    Write-Host "Details: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host "Type: $($_.Exception.GetType().Name)" -ForegroundColor Red
    exit 1
}
