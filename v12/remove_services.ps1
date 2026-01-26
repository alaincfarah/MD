$dir = "c:\new-proj\v12\industries"
$files = Get-ChildItem -Path $dir -Filter *.html
foreach ($file in $files) {
    $content = Get-Content $file.FullName -Raw
    # Pattern to match the Services Supported section
    $pattern = '(?s)\s*<!-- Services Supported -->\s*<section class="section features">.*?Services (We Support|que nous supportons).*?</section>'
    if ($content -match $pattern) {
        Write-Host "Modifying $($file.Name)"
        $newContent = $content -replace $pattern, ""
        Set-Content $file.FullName -Value $newContent -NoNewline
    } else {
        Write-Host "No match in $($file.Name)"
    }
}
