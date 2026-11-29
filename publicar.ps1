# Publica as mudanças do portfólio no GitHub.
# Uso:  .\publicar.ps1 "mensagem do que mudou"
# Sem mensagem, usa a data e a hora.

param([string]$Mensagem)

$ErrorActionPreference = 'Stop'
$git = 'C:\Users\rocha_tais\Downloads\PortableGit\cmd\git.exe'
Set-Location -LiteralPath $PSScriptRoot

function Invoke-Git { & $git @args; if ($LASTEXITCODE -ne 0) { throw "git $($args -join ' ') falhou." } }

Write-Host "`n== Buscando novidades do GitHub ==" -ForegroundColor Cyan
Invoke-Git pull --rebase --autostash

Invoke-Git add -A
& $git diff --cached --quiet
if ($LASTEXITCODE -eq 0) {
    Write-Host "Nada novo para publicar." -ForegroundColor Yellow
} else {
    if (-not $Mensagem) { $Mensagem = "Atualiza portfólio em " + (Get-Date -Format 'dd/MM/yyyy HH:mm') }
    Write-Host "`n== Arquivos alterados ==" -ForegroundColor Cyan
    Invoke-Git status --short
    Invoke-Git commit -m $Mensagem
}

& $git rev-list --count '@{u}..HEAD' | Set-Variable pend
if ([int]$pend -gt 0) {
    Write-Host "`n== Enviando para o GitHub ==" -ForegroundColor Cyan
    Invoke-Git push
    Write-Host "`nPronto! Publicado em https://github.com/rochatais/Portfolio" -ForegroundColor Green
}
