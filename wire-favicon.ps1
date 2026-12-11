# Replaces inline emoji favicon links with real favicon files across all HTML pages
$root = 'D:\Sip\sipcity'
$newTags = @'
  <link rel="icon" type="image/png" sizes="32x32" href="favicon-32.png" />
  <link rel="icon" type="image/png" sizes="256x256" href="favicon.png" />
  <link rel="shortcut icon" href="favicon.ico" />
  <link rel="apple-touch-icon" href="apple-touch-icon.png" />
'@
$count = 0
foreach ($file in (Get-ChildItem $root -Filter '*.html')) {
  $content = [System.IO.File]::ReadAllText($file.FullName, [System.Text.Encoding]::UTF8)
  # Match the whole favicon link line (emoji or entity variant)
  $pattern = '<link rel="icon" href="data:image/svg\+xml,<svg[^>]*>[^\n]*\/>'
  if ($content -match $pattern) {
    $content = [regex]::Replace($content, $pattern, $newTags.Trim())
    [System.IO.File]::WriteAllText($file.FullName, $content, (New-Object System.Text.UTF8Encoding($false)))
    $count++
  }
}
Write-Host "Updated $count HTML files with real favicon links"
