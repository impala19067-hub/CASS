$ErrorActionPreference = 'Stop'

$output = Join-Path $PSScriptRoot 'CaptainAmerica-PC-Standalone.zip'
$parts = Get-ChildItem -LiteralPath $PSScriptRoot -Filter 'CaptainAmerica-PC-Standalone.zip.part*' |
    Sort-Object Name

if ($parts.Count -ne 4) {
    throw 'Download parts 001 through 004 into this folder before running the script.'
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
