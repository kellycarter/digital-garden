$source = "C:\Users\kelly\OneDrive\Documents\Obsidian Vault"
$dest   = "C:\Users\kelly\quartz\content"

robocopy $source $dest /MIR /XD ".obsidian" ".trash" ".git" /XF "index.md" /NFL /NDL /NJH /NJS

Write-Host "Obsidian vault synced to Quartz content!" -ForegroundColor Green
