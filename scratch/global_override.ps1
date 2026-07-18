$html = Get-Content -Raw -Path .\dist\index.html

# 1. Fundos das seções de conteúdo
# Find sections that have background colors other than bg-bgOffWhite or bg-white
$html = [regex]::Replace($html, '(?i)(<section[^>]*?class="[^"]*?)\bbg-accent\b', '$1bg-bgOffWhite')
$html = [regex]::Replace($html, '(?i)(<section[^>]*?class="[^"]*?)\bbg-secondary/\d+\b', '$1bg-bgOffWhite')
$html = [regex]::Replace($html, '(?i)(<section[^>]*?class="[^"]*?)\bbg-primary/\d+\b', '$1bg-bgOffWhite')

# 2. H3 em Roxo Profundo
$html = [regex]::Replace($html, '(?i)(<h3[^>]*?)\btext-secondary\b', '$1text-primary')

# 3. Hover dos botões principais
$html = [regex]::Replace($html, '(?i)\bhover:bg-primary/90\b', 'hover:bg-secondary')

# 4. Rodapé e cores internas
# Footer starts at <footer class="bg-white border-t border-secondary/20 pt-16 pb-8">
# Let's target the footer tag specifically
$html = [regex]::Replace($html, '(?i)<footer class="bg-white border-t border-secondary/20 pt-16 pb-8">', '<footer class="bg-primary pt-16 pb-8">')
# All texts inside the footer must be text-bgOffWhite. We can just change all text-textMain to text-bgOffWhite inside the footer block
# Simple split and replace for footer block
$parts = $html -split '(?i)<footer'
if ($parts.Length -eq 2) {
    $footerContent = $parts[1]
    $footerContent = [regex]::Replace($footerContent, '(?i)\btext-textMain\b', 'text-bgOffWhite')
    # Change any hover:text-primary to hover:text-secondary inside footer
    $footerContent = [regex]::Replace($footerContent, '(?i)\bhover:text-primary\b', 'hover:text-secondary')
    $html = $parts[0] + '<footer' + $footerContent
}

$html | Set-Content -Path .\dist\index.html
Write-Host "Global override script applied successfully."
