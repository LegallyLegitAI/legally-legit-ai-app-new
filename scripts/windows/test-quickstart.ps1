# Test script for verifying quickstart.ps1 idempotency
# This script checks if components are already installed

Write-Host "Testing Legally Legit AI Quickstart Script Idempotency" -ForegroundColor Cyan
Write-Host "=" * 60 -ForegroundColor DarkGray

# Test functions
function Test-Component {
    param(
        [string]$Name,
        [scriptblock]$TestScript
    )
    
    Write-Host -NoNewline "Testing $Name... " -ForegroundColor Yellow
    
    try {
        $result = & $TestScript
        if ($result) {
            Write-Host "✅ Installed" -ForegroundColor Green
            return $true
        }
        else {
            Write-Host "❌ Not installed" -ForegroundColor Red
            return $false
        }
    }
    catch {
        Write-Host "❌ Not installed" -ForegroundColor Red
        return $false
    }
}

# Run tests
$results = @()

$results += Test-Component "Chocolatey" {
    Get-Command choco -ErrorAction SilentlyContinue
}

$results += Test-Component "Node.js (v18+)" {
    if (Get-Command node -ErrorAction SilentlyContinue) {
        $version = node --version
        $versionNum = [Version]($version -replace 'v', '')
        return $versionNum -ge [Version]"18.0.0"
    }
    return $false
}

$results += Test-Component "Git" {
    Get-Command git -ErrorAction SilentlyContinue
}

$results += Test-Component "VS Code" {
    Get-Command code -ErrorAction SilentlyContinue
}

$results += Test-Component "NPM Dependencies" {
    Test-Path "node_modules"
}

$results += Test-Component "Environment File" {
    Test-Path ".env.local"
}

# Summary
Write-Host "`nSummary:" -ForegroundColor Cyan
Write-Host "=" * 60 -ForegroundColor DarkGray

$installed = ($results | Where-Object { $_ }).Count
$total = $results.Count

Write-Host "Components installed: $installed/$total" -ForegroundColor $(if ($installed -eq $total) { "Green" } else { "Yellow" })

if ($installed -eq $total) {
    Write-Host "`n✅ All components are installed!" -ForegroundColor Green
    Write-Host "Running quickstart.ps1 should detect existing installations." -ForegroundColor Cyan
}
else {
    Write-Host "`n⚠️  Some components are missing." -ForegroundColor Yellow
    Write-Host "Running quickstart.ps1 will install missing components." -ForegroundColor Cyan
}

Write-Host "`nTo run the quickstart script:" -ForegroundColor Magenta
Write-Host "  .\scripts\windows\quickstart.ps1" -ForegroundColor White
