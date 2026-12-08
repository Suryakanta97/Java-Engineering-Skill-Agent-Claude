param(
    [switch]$Force
)

$ErrorActionPreference = "Stop"
$PackageRoot = Split-Path -Parent $PSScriptRoot
$Source = Join-Path $PackageRoot "project-template\.claude\skills\java-engineering"
$Destination = Join-Path $HOME ".claude\skills\java-engineering"

if (-not (Test-Path $Source)) {
    throw "Skill source not found: $Source"
}

New-Item -ItemType Directory -Force -Path $Destination | Out-Null
$sourceFile = Join-Path $Source "SKILL.md"
$destinationFile = Join-Path $Destination "SKILL.md"

if ((Test-Path $destinationFile) -and -not $Force) {
    Write-Host "Existing skill preserved: $destinationFile"
    Write-Host "Use -Force to replace it after backing it up."
    exit 0
}

Copy-Item -Path $sourceFile -Destination $destinationFile -Force
Write-Host "Installed Java Engineering skill:"
Write-Host $destinationFile
