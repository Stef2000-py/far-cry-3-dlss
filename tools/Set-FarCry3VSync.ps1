[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [string]$ConfigPath = (Join-Path ([System.Environment]::GetFolderPath([System.Environment+SpecialFolder]::MyDocuments)) 'My Games\Far Cry 3\GamerProfile.xml')
)

$ErrorActionPreference = 'Stop'

if (-not (Test-Path -LiteralPath $ConfigPath -PathType Leaf)) {
    throw "Far Cry 3 config not found: $ConfigPath. Start the game once, or pass -ConfigPath."
}

$resolvedPath = (Resolve-Path -LiteralPath $ConfigPath).Path
$readerSettings = [System.Xml.XmlReaderSettings]::new()
$readerSettings.DtdProcessing = [System.Xml.DtdProcessing]::Prohibit
$readerSettings.XmlResolver = $null
$reader = [System.Xml.XmlReader]::Create($resolvedPath, $readerSettings)
$document = [System.Xml.XmlDocument]::new()
$document.PreserveWhitespace = $true

try {
    $document.Load($reader)
}
finally {
    $reader.Dispose()
}

$renderProfiles = $document.SelectNodes("//*[local-name()='RenderProfile']")
if ($renderProfiles.Count -ne 1) {
    throw "Expected one RenderProfile element in '$resolvedPath'; left the file unchanged."
}

$vsyncNodes = $renderProfiles[0].SelectNodes("./*[local-name()='VSync']")
if ($vsyncNodes.Count -ne 1) {
    throw "Expected one RenderProfile/VSync element with a value attribute; left the file unchanged."
}

$valueAttribute = $vsyncNodes[0].Attributes['value']
if ($null -eq $valueAttribute) {
    throw "Expected one RenderProfile/VSync element with a value attribute; left the file unchanged."
}

if ($valueAttribute.Value -notin @('0', '1')) {
    throw "Unexpected VSync value '$($valueAttribute.Value)'; expected 0 or 1, left the file unchanged."
}

if ($valueAttribute.Value -eq '0') {
    Write-Output "V-Sync is already disabled in '$resolvedPath'."
    return
}

if (-not $PSCmdlet.ShouldProcess($resolvedPath, 'Disable Far Cry 3 V-Sync')) {
    return
}

$backupPath = "$resolvedPath.backup.$(Get-Date -Format 'yyyyMMdd-HHmmss-fff')"
$temporaryPath = Join-Path `
    (Split-Path -Parent $resolvedPath) `
    ".GamerProfile.$([guid]::NewGuid().ToString('N')).tmp"

Copy-Item -LiteralPath $resolvedPath -Destination $backupPath
$valueAttribute.Value = '0'

try {
    $document.Save($temporaryPath)
    [System.IO.File]::Replace($temporaryPath, $resolvedPath, $null)
}
finally {
    if (Test-Path -LiteralPath $temporaryPath) {
        Remove-Item -LiteralPath $temporaryPath
    }
}

Write-Output 'Disabled in-game V-Sync. Restart Far Cry 3 for the change to take effect.'
Write-Output "Backup: $backupPath"
Write-Output 'If you see tearing, restore the backup or re-enable V-Sync in the game settings.'
