# Generates favicon.png (256x256), favicon-32.png, apple-touch-icon.png (180x180) and favicon.ico
Add-Type -AssemblyName System.Drawing
$root = 'D:\Sip\sipcity'

function Draw-Icon([int]$size) {
  $bmp = New-Object System.Drawing.Bitmap($size, $size)
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
  $g.Clear([System.Drawing.Color]::FromArgb(20, 21, 27))

  # gold circle background
  $brushGold = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(245, 185, 20))
  $g.FillEllipse($brushGold, [int]($size*0.12), [int]($size*0.12), [int]($size*0.76), [int]($size*0.76))

  # dark "S" letter
  $font = New-Object System.Drawing.Font('Arial', [int]($size*0.52), [System.Drawing.FontStyle]::Bold, [System.Drawing.GraphicsUnit]::Pixel)
  $sf = New-Object System.Drawing.StringFormat
  $sf.Alignment = [System.Drawing.StringAlignment]::Center
  $sf.LineAlignment = [System.Drawing.StringAlignment]::Center
  $brushDark = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(20, 21, 27))
  $rect = New-Object System.Drawing.RectangleF(0, [int]($size*0.04), $size, $size)
  $g.DrawString('S', $font, $brushDark, $rect, $sf)

  $font.Dispose(); $brushGold.Dispose(); $brushDark.Dispose(); $sf.Dispose(); $g.Dispose()
  return $bmp
}

$b256 = Draw-Icon 256
$b256.Save((Join-Path $root 'favicon.png'), [System.Drawing.Imaging.ImageFormat]::Png)
$b256.Dispose()

$b32 = Draw-Icon 32
$b32.Save((Join-Path $root 'favicon-32.png'), [System.Drawing.Imaging.ImageFormat]::Png)

# ICO from 32px bitmap handle
$hIcon = $b32.GetHicon()
$ico = [System.Drawing.Icon]::FromHandle($hIcon)
$fs = [System.IO.File]::Create((Join-Path $root 'favicon.ico'))
$ico.Save($fs)
$fs.Dispose(); $ico.Dispose(); $b32.Dispose()

$b180 = Draw-Icon 180
$b180.Save((Join-Path $root 'apple-touch-icon.png'), [System.Drawing.Imaging.ImageFormat]::Png)
$b180.Dispose()

Write-Host "Created favicon.png, favicon-32.png, favicon.ico, apple-touch-icon.png"
