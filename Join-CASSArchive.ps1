$ErrorActionPreference = 'Stop'

$output = Join-Path $PSScriptRoot 'CaptainAmerica-PC-Standalone.zip'
$parts = Get-ChildItem -LiteralPath $PSScriptRoot -Filter 'CaptainAmerica-PC-Standalone.zip.part*' |
    Sort-Object Name

foreach ($index in 1..4) {
    $requiredName = 'CaptainAmerica-PC-Standalone.zip.part{0:D3}' -f $index
    if (-not ($parts.Name -contains $requiredName)) {
        throw "Missing $requiredName. Download every archive part (001 through 004) into this same folder."
    }
}

$outputStream = [IO.File]::Create($output)
try {
    foreach ($part in $parts) {
        $inputStream = [IO.File]::OpenRead($part.FullName)
        try {
            $inputStream.CopyTo($outputStream)
        }
        finally {
            $inputStream.Dispose()
        }
        Write-Host ('Added ' + $part.Name)
    }
}
finally {
    $outputStream.Dispose()
}

Write-Host ('Created ' + $output)
