param(
    [string]$OutputPath = (Join-Path $PSScriptRoot "dist")
)

$addonName = "MacroMaker"
$tocPath = Join-Path $PSScriptRoot "MacroMaker.toc"
$versionLine = Select-String -LiteralPath $tocPath -Pattern '^## Version:\s*(.+)$' | Select-Object -First 1
if (-not $versionLine) {
    throw "No ## Version entry was found in MacroMaker.toc."
}
$version = $versionLine.Matches[0].Groups[1].Value.Trim()
$stageRoot = Join-Path ([System.IO.Path]::GetTempPath()) ("MacroMakerPackage_" + [guid]::NewGuid().ToString("N"))
$stageAddon = Join-Path $stageRoot $addonName
$zipPath = Join-Path $OutputPath ("MacroMaker-" + $version + ".zip")

New-Item -ItemType Directory -Path $stageAddon -Force | Out-Null
New-Item -ItemType Directory -Path $OutputPath -Force | Out-Null

$files = @("MacroMaker.toc", "Core.lua", "Locale.lua", "Data.lua", "Spellbook.lua", "MacroStore.lua", "UI.lua", "README.md", "CHANGELOG.md")
foreach ($file in $files) {
    Copy-Item -LiteralPath (Join-Path $PSScriptRoot $file) -Destination $stageAddon
}

if (Test-Path -LiteralPath $zipPath) {
    Remove-Item -LiteralPath $zipPath
}
Compress-Archive -LiteralPath $stageAddon -DestinationPath $zipPath
Remove-Item -LiteralPath $stageRoot -Recurse

Write-Output $zipPath
