$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$archive = Join-Path $root 'ITACHI-main (1).zip'
if (-not (Test-Path -LiteralPath $archive)) { throw 'ITACHI-main (1).zip was not found beside the ALOO-POTATO folder.' }
$destination = Join-Path $PSScriptRoot 'build-source'
if (Test-Path -LiteralPath $destination) { Remove-Item -LiteralPath $destination -Recurse -Force }
New-Item -ItemType Directory -Path $destination | Out-Null
Expand-Archive -LiteralPath $archive -DestinationPath $destination -Force
$source = Join-Path $destination 'ITACHI-main'
$patchRoot = Join-Path $PSScriptRoot 'patches'
Get-ChildItem -LiteralPath $patchRoot -File -Recurse | ForEach-Object {
  $relative = $_.FullName.Substring($patchRoot.Length).TrimStart([IO.Path]::DirectorySeparatorChar)
  $target = Join-Path $source $relative
  New-Item -ItemType Directory -Path (Split-Path -Parent $target) -Force | Out-Null
  Copy-Item -LiteralPath $_.FullName -Destination $target -Force
}
Write-Host 'ALOO source prepared at:' -ForegroundColor Green
Write-Host $source
Write-Host 'Original ZIP was not modified.'