param(
    [Parameter(Mandatory = $true)]
    [string]$ProjectPath,

    [switch]$Force
)

$ErrorActionPreference = "Stop"
$PackageRoot = Split-Path -Parent $PSScriptRoot
$Template = Join-Path $PackageRoot "project-template"
$Target = (Resolve-Path -LiteralPath $ProjectPath).Path

if (-not (Test-Path $Template)) {
    throw "Project template not found: $Template"
}

$copied = 0
$skipped = 0

Get-ChildItem -LiteralPath $Template -Recurse -File | ForEach-Object {
    $relative = $_.FullName.Substring($Template.Length).TrimStart('\','/')
    $destination = Join-Path $Target $relative
    $parent = Split-Path -Parent $destination

    if (-not (Test-Path $parent)) {
        New-Item -ItemType Directory -Force -Path $parent | Out-Null
    }

    if ((Test-Path $destination) -and -not $Force) {
        Write-Host "SKIP existing: $relative"
        $script:skipped++
    }
    else {
        Copy-Item -LiteralPath $_.FullName -Destination $destination -Force
        Write-Host "COPY: $relative"
        $script:copied++
    }
}

Write-Host ""
Write-Host "Installation finished. Copied: $copied; skipped: $skipped"
Write-Host "Review CLAUDE.md, .claude/project-context.md, and .claude/settings.json."
if ($Force) {
    Write-Warning "Force was used. Existing files may have been overwritten."
}
