param([Parameter(Mandatory)] [string]$BoardDirectory)

$ErrorActionPreference = 'Stop'

$boardName = Split-Path -Path $BoardDirectory -Leaf
$production = Join-Path $BoardDirectory 'production'
$releases = Join-Path $BoardDirectory 'releases'
$artifacts = @("$boardName.zip", 'bom.csv', 'positions.csv', 'designators.csv', 'netlist.ipc')

foreach ($artifact in $artifacts) {
    $file = Get-Item -LiteralPath (Join-Path $production $artifact) -ErrorAction SilentlyContinue
    if (!$file -or $file.PSIsContainer -or $file.Length -eq 0) {
        throw "Missing or empty export file '$artifact'. Finish generating the $boardName export in Fabrication Toolkit first."
    }
}

$lastRevision = 0
foreach ($folder in (Get-ChildItem -LiteralPath $releases -Directory)) {
    if ($folder.Name -match '^v(\d+)\.\d+$') {
        $lastRevision = [Math]::Max($lastRevision, [int]$Matches[1])
    }
}
$revision = 'v{0}.0' -f ($lastRevision + 1)
$destination = Join-Path $releases $revision
$staging = Join-Path $production ('.release-' + [guid]::NewGuid())
New-Item -ItemType Directory -Path $staging | Out-Null

try {
    foreach ($artifact in $artifacts) {
        Copy-Item -LiteralPath (Join-Path $production $artifact) -Destination $staging
    }
    [IO.Directory]::Move($staging, $destination)
} finally {
    if (Test-Path -LiteralPath $staging) {
        Get-ChildItem -LiteralPath $staging -File | Remove-Item
        Remove-Item -LiteralPath $staging
    }
}

Write-Output "Saved $boardName fabrication snapshot to $destination"
