$dir = "c:\new-proj\v12\industries"
$files = Get-ChildItem -Path $dir -Filter *.html
foreach ($file in $files) {
    $content = Get-Content $file.FullName -Raw
    # Pattern to match the Services Supported section by the comment
    $pattern = '(?s)\s*<!-- Services Supported -->\s*<section class="section features">.*?</section>'
    if ($content -match $pattern) {
        Write-Host "Modifying $($file.Name)"
        $newContent = $content -replace $pattern, ""
        Set-Content $file.FullName -Value $newContent -NoNewline
    } else {
        # Fallback: look for the subtitle even without the comment
        $pattern2 = '(?s)\s*<section class="section features">\s*<div class="container">\s*<div class="section-header">\s*<p class="section-subtitle">[^<]*(Support|supportons|Niches|Professions|Practices|Common|Spcialits)[^<]*</p>.*?</section>'
        if ($content -match $pattern2) {
             Write-Host "Modifying (fallback) $($file.Name)"
             $newContent = $content -replace $pattern2, ""
             Set-Content $file.FullName -Value $newContent -NoNewline
        } else {
             Write-Host "No match in $($file.Name)"
        }
    }
}
