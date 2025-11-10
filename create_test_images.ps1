Write-Host "Creating test images..." -ForegroundColor Cyan

$imagesDir = "bind-mount-images"

if (-not (Test-Path $imagesDir)) {
    New-Item -ItemType Directory -Path $imagesDir | Out-Null
    Write-Host "Created directory: $imagesDir" -ForegroundColor Green
}

$images = @(
    @{ Name = "image1.svg"; Color = "#ff6b6b"; Text = "Image 1" },
    @{ Name = "image2.svg"; Color = "#4ecdc4"; Text = "Image 2" },
    @{ Name = "image3.svg"; Color = "#95e1d3"; Text = "Image 3" },
    @{ Name = "image4.svg"; Color = "#f38181"; Text = "Image 4" },
    @{ Name = "image5.svg"; Color = "#aa96da"; Text = "Image 5" }
)

foreach ($img in $images) {
    $svgContent = '<svg xmlns="http://www.w3.org/2000/svg" width="400" height="300">' + "`n" +
                  '  <rect width="400" height="300" fill="' + $img.Color + '"/>' + "`n" +
                  '  <text x="200" y="140" font-family="Arial" font-size="48" font-weight="bold" fill="white" text-anchor="middle" dominant-baseline="middle">' + $img.Text + '</text>' + "`n" +
                  '  <text x="200" y="190" font-family="Arial" font-size="24" fill="white" text-anchor="middle" dominant-baseline="middle">Bind Mount Test</text>' + "`n" +
                  '  <circle cx="100" cy="80" r="30" fill="white" opacity="0.3"/>' + "`n" +
                  '  <circle cx="300" cy="220" r="40" fill="white" opacity="0.2"/>' + "`n" +
                  '</svg>'
    
    $filePath = Join-Path $imagesDir $img.Name
    [System.IO.File]::WriteAllText($filePath, $svgContent, [System.Text.Encoding]::UTF8)
    Write-Host "Created: $($img.Name)" -ForegroundColor Green
}

Write-Host ""
Write-Host "Done! Created $($images.Count) images in directory: $imagesDir/" -ForegroundColor Green
Write-Host "Now you can run: docker-compose up --build" -ForegroundColor Cyan
