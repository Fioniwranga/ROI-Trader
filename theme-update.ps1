$files = Get-ChildItem -Path "." -Filter "*.html"
foreach ($f in $files) {
    # Read text keeping UTF8 encoding intact
    $content = [System.IO.File]::ReadAllText($f.FullName, [System.Text.Encoding]::UTF8)
    
    # Simple Hex Replacements (case insensitive by default in regex)
    $content = [regex]::Replace($content, '(?i)#FFD700', '#0f9c4d')
    $content = [regex]::Replace($content, '(?i)#A9801C', '#ee3234')
    $content = [regex]::Replace($content, '(?i)#DA9100', '#c12124')
    $content = [regex]::Replace($content, '(?i)#ffb300', '#ee3234')
    $content = [regex]::Replace($content, '(?i)#fff7bc', '#d0f5e1')
    
    # RGBA replacements (handling potential whitespace variations)
    $content = [regex]::Replace($content, '(?i)rgba\(\s*255\s*,\s*215\s*,\s*0', 'rgba(15, 156, 77')
    $content = [regex]::Replace($content, '(?i)rgba\(\s*255\s*,\s*191\s*,\s*0', 'rgba(15, 156, 77')
    $content = [regex]::Replace($content, '(?i)rgba\(\s*169\s*,\s*128\s*,\s*28', 'rgba(238, 50, 52')
    $content = [regex]::Replace($content, '(?i)rgba\(\s*218\s*,\s*145\s*,\s*0', 'rgba(193, 33, 36')
    
    # Write text back safely
    [System.IO.File]::WriteAllText($f.FullName, $content, [System.Text.Encoding]::UTF8)
}
Write-Output "Theme correctly updated on $($files.Count) files."
