<#
.SYNOPSIS
    Automated Infrastructure as Code validation for Terraform & Bicep.
#>
[CmdletBinding()]
param(
    [string]$RootPath = (Split-Path -Parent $PSScriptRoot)
)

$ErrorActionPreference = 'Stop'
Write-Host "=== Validating Terraform Formatting & Configuration ===" -ForegroundColor Cyan

if (Get-Command terraform -ErrorAction SilentlyContinue) {
    terraform -chdir="$RootPath" fmt -check -recursive
    foreach ($env in @('dev', 'uat', 'prod')) {
        $envPath = Join-Path $RootPath "terraform/environments/$env"
        Write-Host "Validating environment: $env" -ForegroundColor Yellow
        terraform -chdir="$envPath" init -backend=false -input=false | Out-Null
        terraform -chdir="$envPath" validate
    }
} else {
    Write-Warning "Terraform CLI not found in PATH; skipping Terraform checks."
}

Write-Host "=== Validating Bicep Templates ===" -ForegroundColor Cyan
if (Get-Command az -ErrorAction SilentlyContinue) {
    az bicep build --file (Join-Path $RootPath "bicep/main.bicep") --stdout | Out-Null
    Write-Host "Bicep build succeeded." -ForegroundColor Green
} else {
    Write-Warning "Azure CLI not found in PATH; skipping Bicep build."
}
