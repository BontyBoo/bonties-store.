$root = "C:\gafas-store-dark-pro"
$zipPath = "$root\bonties-store.zip"

if (Test-Path $zipPath) { Remove-Item $zipPath -Force }

Add-Type -AssemblyName System.IO.Compression.FileSystem
[System.IO.Compression.ZipFile]::CreateFromDirectory($root, $zipPath)

Write-Host "ZIP creado en: $zipPath"
