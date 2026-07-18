$html = Get-Content -Raw -Path .\dist\index.html

# 1. Títulos Principais H1, H2: text-primary (#4F2C6C). 
# Already done in previous step, but let's ensure no opacities.
$html = [regex]::Replace($html, '(?i)(<h[12][^>]*?)\btext-primary/\d+\b', '$1text-primary')

# 2. Textos Corridos (Parágrafos, spans): text-textMain (#60404E) SEM OPACIDADE
# Replace all text-textMain/XX with text-textMain
$html = [regex]::Replace($html, '(?i)\btext-textMain/\d+\b', 'text-textMain')

# 3. Remover cinzas genéricos
$html = [regex]::Replace($html, '(?i)\bbg-gray-\d+\b', 'bg-accent')
$html = [regex]::Replace($html, '(?i)\btext-gray-\d+\b', 'text-textMain')

# 4. Botões e CTAs: bg-primary and text-white
# Replace text-bgOffWhite back to text-white on buttons that have bg-primary
$html = [regex]::Replace($html, '(?i)\btext-bgOffWhite\b(?=[^>]*?bg-primary)', 'text-white')
$html = [regex]::Replace($html, '(?i)(<a[^>]*bg-primary[^>]*?)\btext-bgOffWhite\b', '$1text-white')
$html = [regex]::Replace($html, '(?i)(<button[^>]*bg-primary[^>]*?)\btext-bgOffWhite\b', '$1text-white')

# 5. Icons e linhas divisórias em Rosa Queimado (text-secondary or bg-secondary)
# Icons are usually text-accent in some places, the prompt says "Usar --rosa-queimado" (#C2978A) for Icons and Dividers
# Let's find text-accent and bg-accent/30 and change them to text-secondary and bg-secondary/30 if they are dividers
$html = [regex]::Replace($html, '(?i)\btext-accent\b(?=[^>]*?<svg)', 'text-secondary')
$html = [regex]::Replace($html, '(?i)(<svg[^>]*?)\btext-accent\b', '$1text-secondary')

# 6. Dividers (w-px bg-accent/30) -> bg-secondary
$html = [regex]::Replace($html, '(?i)\bbg-accent/30\b', 'bg-secondary/30')

$html | Set-Content -Path .\dist\index.html
Write-Host "Strict rules applied."
