# Instala o metodo-apps no Claude Code deste PC (pasta ~\.claude), sem precisar da CLI.
# - Copia as skills para ~\.claude\skills e os agentes para ~\.claude\agents
# - Copia o hook protege-segredos e registra em ~\.claude\settings.json (com backup)
#
# Uso:
#   .\scripts\Instalar.ps1            instala ou atualiza
#   .\scripts\Instalar.ps1 -Remover   desinstala
#   .\scripts\Instalar.ps1 -Forcar    sobrescreve skills/agentes de mesmo nome que não vieram daqui
param(
    [switch]$Remover,
    [switch]$Forcar
)
$ErrorActionPreference = 'Stop'

$raiz       = Split-Path -Parent $PSScriptRoot
$claude     = Join-Path $env:USERPROFILE '.claude'
$destSkills = Join-Path $claude 'skills'
$destAgents = Join-Path $claude 'agents'
$destHook   = Join-Path $claude 'metodo-apps'
$settings   = Join-Path $claude 'settings.json'
$marca      = '.metodo-apps'          # arquivo que marca o que foi instalado por este script
$utf8SemBom = New-Object System.Text.UTF8Encoding($false)

function Write-Passo($texto) { Write-Host "  $texto" -ForegroundColor Gray }

function Read-Settings {
    if (Test-Path $settings) {
        $texto = [IO.File]::ReadAllText($settings)
        if ($texto.Trim()) { return ($texto | ConvertFrom-Json) }
    }
    return New-Object PSObject
}

function Save-Settings($cfg) {
    if (Test-Path $settings) {
        Copy-Item $settings "$settings.bak" -Force
        Write-Passo "Backup: $settings.bak"
    }
    $json = ConvertTo-Json -InputObject $cfg -Depth 30
    [IO.File]::WriteAllText($settings, $json, $utf8SemBom)
}

function Remove-HookMetodo($cfg) {
    # Tira do settings.json qualquer entrada de hook que chame o protege-segredos.
    if (-not ($cfg.PSObject.Properties.Name -contains 'hooks')) { return }
    if (-not ($cfg.hooks.PSObject.Properties.Name -contains 'PreToolUse')) { return }
    $restantes = @($cfg.hooks.PreToolUse | Where-Object {
        $cmds = @($_.hooks | ForEach-Object { $_.command }) -join ' '
        $cmds -notmatch 'protege-segredos'
    })
    $cfg.hooks.PreToolUse = $restantes
}

# ---------------------------------------------------------------- remover
if ($Remover) {
    Write-Host "Removendo metodo-apps..." -ForegroundColor Cyan
    foreach ($skill in Get-ChildItem (Join-Path $raiz 'skills') -Directory) {
        $alvo = Join-Path $destSkills $skill.Name
        if (Test-Path (Join-Path $alvo $marca)) { Remove-Item $alvo -Recurse -Force; Write-Passo "skill $($skill.Name)" }
    }
    foreach ($agente in Get-ChildItem (Join-Path $raiz 'agents') -Filter *.md) {
        $alvo = Join-Path $destAgents $agente.Name
        $conteudo = if (Test-Path $alvo) { [IO.File]::ReadAllText($alvo) } else { '' }
        if ($conteudo -match 'metodo-apps:instalado') { Remove-Item $alvo -Force; Write-Passo "agente $($agente.Name)" }
    }
    if (Test-Path $destHook) { Remove-Item $destHook -Recurse -Force; Write-Passo 'hook protege-segredos' }
    if (Test-Path $settings) { $cfg = Read-Settings; Remove-HookMetodo $cfg; Save-Settings $cfg }
    Write-Host "Pronto. Reinicie as sessões do Claude Code." -ForegroundColor Green
    return
}

# ---------------------------------------------------------------- instalar
Write-Host "Instalando metodo-apps em $claude" -ForegroundColor Cyan
New-Item -ItemType Directory -Force $destSkills, $destAgents, $destHook | Out-Null

# Skills
foreach ($skill in Get-ChildItem (Join-Path $raiz 'skills') -Directory) {
    $alvo = Join-Path $destSkills $skill.Name
    if ((Test-Path $alvo) -and -not (Test-Path (Join-Path $alvo $marca)) -and -not $Forcar) {
        Write-Warning "Já existe uma skill '$($skill.Name)' que não é do metodo-apps. Pulei (use -Forcar para sobrescrever)."
        continue
    }
    if (Test-Path $alvo) { Remove-Item $alvo -Recurse -Force }
    Copy-Item $skill.FullName $alvo -Recurse
    [IO.File]::WriteAllText((Join-Path $alvo $marca), "Instalado por metodo-apps a partir de $raiz`n", $utf8SemBom)
    Write-Passo "skill /$($skill.Name)"
}

# Agentes (a marca vai num comentário HTML no fim do arquivo)
foreach ($agente in Get-ChildItem (Join-Path $raiz 'agents') -Filter *.md) {
    $alvo = Join-Path $destAgents $agente.Name
    if ((Test-Path $alvo) -and -not $Forcar) {
        if ([IO.File]::ReadAllText($alvo) -notmatch 'metodo-apps:instalado') {
            Write-Warning "Já existe um agente '$($agente.Name)' que não é do metodo-apps. Pulei (use -Forcar)."
            continue
        }
    }
    $texto = [IO.File]::ReadAllText($agente.FullName) + "`n<!-- metodo-apps:instalado -->`n"
    [IO.File]::WriteAllText($alvo, $texto, $utf8SemBom)
    Write-Passo "agente $($agente.BaseName)"
}

# Hook
$hookOrigem = Join-Path $raiz 'hooks\protege-segredos.sh'
$hookAlvo   = Join-Path $destHook 'protege-segredos.sh'
Copy-Item $hookOrigem $hookAlvo -Force
$hookBash = $hookAlvo -replace '\\', '/'

$cfg = Read-Settings
Remove-HookMetodo $cfg
if (-not ($cfg.PSObject.Properties.Name -contains 'hooks')) {
    $cfg | Add-Member -NotePropertyName hooks -NotePropertyValue (New-Object PSObject)
}
if (-not ($cfg.hooks.PSObject.Properties.Name -contains 'PreToolUse')) {
    $cfg.hooks | Add-Member -NotePropertyName PreToolUse -NotePropertyValue @()
}
$entrada = [pscustomobject]@{
    matcher = 'Read|Edit|Write|MultiEdit|NotebookEdit'
    hooks   = @([pscustomobject]@{ type = 'command'; command = "bash `"$hookBash`"" })
}
$cfg.hooks.PreToolUse = @($cfg.hooks.PreToolUse) + $entrada
Save-Settings $cfg
Write-Passo "hook protege-segredos registrado em $settings"

Write-Host ""
Write-Host "Pronto. Abra uma sessão nova do Claude Code e digite /processo ou /novo-projeto." -ForegroundColor Green
Write-Host "Skills de terceiros recomendadas: docs\SKILLS-TERCEIROS.md" -ForegroundColor Green
