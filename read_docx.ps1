Add-Type -AssemblyName System.IO.Compression.FileSystem
$docPath = 'C:\Users\benja\OneDrive\Desktop\_______\AI\QA superpower App\Data\Design to Developer Handoff Guide - Freezo.docx'
$zip = [System.IO.Compression.ZipFile]::OpenRead($docPath)
$entry = $zip.Entries | Where-Object { $_.FullName -eq 'word/document.xml' }
$stream = $entry.Open()
$reader = New-Object System.IO.StreamReader($stream)
$content = $reader.ReadToEnd()
$reader.Close()
$stream.Close()
$zip.Dispose()
$text = $content -replace '<[^>]+>', ' ' -replace '\s+', ' '
Write-Output $text
