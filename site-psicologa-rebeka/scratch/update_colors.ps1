$html = Get-Content -Raw -Path .\dist\index.html

# H1 and H2: text-primary (Roxo Profundo)
$html = [regex]::Replace($html, '(?i)(<h[12][^>]*?)\btext-textMain\b', '$1text-primary')
$html = [regex]::Replace($html, '(?i)(<h[12][^>]*?)\btext-bgOffWhite\b', '$1text-primary')

# H3 and H4: text-secondary (Rosa Queimado)
$html = [regex]::Replace($html, '(?i)(<h[34][^>]*?)\btext-textMain\b', '$1text-secondary')
$html = [regex]::Replace($html, '(?i)(<h[34][^>]*?)\btext-primary\b', '$1text-secondary')

# Pre-titles (span with uppercase): text-secondary
$html = [regex]::Replace($html, '(?i)(<span[^>]*?\buppercase\b[^>]*?)\btext-textMain/70\b', '$1text-secondary')
$html = [regex]::Replace($html, '(?i)(<span[^>]*?\buppercase\b[^>]*?)\btext-textMain\b', '$1text-secondary')
$html = [regex]::Replace($html, '(?i)(<h[34][^>]*?\buppercase\b[^>]*?)\btext-textMain\b', '$1text-secondary')

# Depoimentos Background: bg-accent (Bege Suave)
$html = [regex]::Replace($html, 'id="depoimentos" class="section-padding bg-bgOffWhite"', 'id="depoimentos" class="section-padding bg-accent"')
$html = [regex]::Replace($html, 'id="depoimentos" class="section-padding bg-white"', 'id="depoimentos" class="section-padding bg-accent"')

# Button text: text-bgOffWhite instead of text-white when using bg-primary
$html = [regex]::Replace($html, '(?i)\btext-white\b(?=[^>]*?bg-primary)', 'text-bgOffWhite')

$html | Set-Content -Path .\dist\index.html
Write-Host "Replaced successfully."
