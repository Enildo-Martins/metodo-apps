# Instala o Mutirão no Claude Code (~\.claude) e no Antigravity (~\.gemini\config) deste PC, sem precisar da CLI.
# Claude Code:
# - Copia as skills para ~\.claude\skills e os agentes para ~\.claude\agents
# - Copia o hook protege-segredos e registra em ~\.claude\settings.json (com backup)
# Antigravity (se ~\.gemini existir):
# - Copia as skills para ~\.gemini\config\skills e os agentes (como referência) para ~\.gemini\config\mutirao\agents
# - Grava as regras em ~\.gemini\config\AGENTS.md (regras do metodo + suas regras pessoais)
# - Registra o hook protege-segredos em ~\.gemini\config\hooks.json
#
# Uso:
#   .\scripts\Instalar.ps1                     instala ou atualiza (rode de novo depois de editar suas regras)
#   .\scripts\Instalar.ps1 -Remover            desinstala
#   .\scripts\Instalar.ps1 -Forcar             sobrescreve itens de mesmo nome que não vieram daqui
#   .\scripts\Instalar.ps1 -SemAntigravity     instala só no Claude Code
#   .\scripts\Instalar.ps1 -RegrasPessoais X   arquivo de regras pessoais (padrão: ..\AGENTS.md, a pasta-mãe dos projetos)
param(
    [switch]$Remover,
    [switch]$Forcar,
    [switch]$SemAntigravity,
    [string]$RegrasPessoais
)
$ErrorActionPreference = 'Stop'

$raiz       = Split-Path -Parent $PSScriptRoot
$claude     = Join-Path $env:USERPROFILE '.claude'
$destSkills = Join-Path $claude 'skills'
$destAgents = Join-Path $claude 'agents'
$destHook   = Join-Path $claude 'mutirao'
$settings   = Join-Path $claude 'settings.json'
$marca      = '.mutirao'              # arquivo que marca o que foi instalado por este script
$marcaAntiga = '.metodo-apps'         # marca da versão antiga (antes de virar Mutirão)
$regexAgente = 'mutirao:instalado|metodo-apps:instalado'
$utf8SemBom = New-Object System.Text.UTF8Encoding($false)

$gemini       = Join-Path $env:USERPROFILE '.gemini'
$agConfig     = Join-Path $gemini 'config'
$agSkills     = Join-Path $agConfig 'skills'
$agMetodo     = Join-Path $agConfig 'mutirao'
$agRegras     = Join-Path $agConfig 'AGENTS.md'
$agHooks      = Join-Path $agConfig 'hooks.json'
$agChaveHook  = 'mutirao-protege-segredos'
$agChaveAntiga = 'metodo-apps-protege-segredos'
$marcaRegras  = '<!-- mutirao:regras -->'
$regexRegras  = '<!-- (mutirao|metodo-apps):regras -->'
$usarAntigravity = (Test-Path $gemini) -and -not $SemAntigravity
if (-not $RegrasPessoais) { $RegrasPessoais = Join-Path (Split-Path -Parent $raiz) 'AGENTS.md' }

function Write-Passo($texto) { Write-Host "  $texto" -ForegroundColor Gray }

function Test-Nosso($pasta) {
    (Test-Path (Join-Path $pasta $marca)) -or (Test-Path (Join-Path $pasta $marcaAntiga))
}

function Remove-VersaoAntiga {
    # Limpa o que a versão antiga (metodo-apps) instalou com outro nome.
    $velhoHook = Join-Path $claude 'metodo-apps'
    if (Test-Path $velhoHook) { Remove-Item $velhoHook -Recurse -Force; Write-Passo "removido $velhoHook (nome antigo)" }
    $velhoAgente = Join-Path $destAgents 'executor-gemini.md'
    if ((Test-Path $velhoAgente) -and ([IO.File]::ReadAllText($velhoAgente) -match $regexAgente)) {
        Remove-Item $velhoAgente -Force; Write-Passo 'removido agente executor-gemini (agora executor-agy)'
    }
    $velhoAg = Join-Path $agConfig 'metodo-apps'
    if (Test-Path $velhoAg) { Remove-Item $velhoAg -Recurse -Force; Write-Passo "removido $velhoAg (nome antigo)" }
    if (Test-Path $agHooks) {
        $hk = Read-Json $agHooks
        if ($hk.PSObject.Properties.Name -contains $agChaveAntiga) {
            $hk.PSObject.Properties.Remove($agChaveAntiga); Save-Json $hk $agHooks
            Write-Passo 'removido hook antigo do hooks.json do Antigravity'
        }
    }
}

function Install-Skills($origem, $destino) {
    New-Item -ItemType Directory -Force $destino | Out-Null
    foreach ($skill in Get-ChildItem $origem -Directory) {
        $alvo = Join-Path $destino $skill.Name
        if ((Test-Path $alvo) -and -not (Test-Nosso $alvo) -and -not $Forcar) {
            Write-Warning "Já existe uma skill '$($skill.Name)' em $destino que não é do Mutirão. Pulei (use -Forcar)."
            continue
        }
        if (Test-Path $alvo) { Remove-Item $alvo -Recurse -Force }
        Copy-Item $skill.FullName $alvo -Recurse
        [IO.File]::WriteAllText((Join-Path $alvo $marca), "Instalado pelo Mutirão a partir de $raiz`n", $utf8SemBom)
        Write-Passo "skill $($skill.Name)"
    }
}

function Remove-Skills($destino) {
    foreach ($skill in Get-ChildItem (Join-Path $raiz 'skills') -Directory) {
        $alvo = Join-Path $destino $skill.Name
        if (Test-Nosso $alvo) { Remove-Item $alvo -Recurse -Force; Write-Passo "skill $($skill.Name)" }
    }
}

function Read-Json($caminho) {
    if (Test-Path $caminho) {
        $texto = [IO.File]::ReadAllText($caminho)
        if ($texto.Trim()) { return ($texto | ConvertFrom-Json) }
    }
    return New-Object PSObject
}

function Save-Json($cfg, $caminho) {
    if (Test-Path $caminho) { Copy-Item $caminho "$caminho.bak" -Force }
    [IO.File]::WriteAllText($caminho, (ConvertTo-Json -InputObject $cfg -Depth 30), $utf8SemBom)
}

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
    Write-Host "Removendo o Mutirão..." -ForegroundColor Cyan
    Remove-VersaoAntiga
    foreach ($skill in Get-ChildItem (Join-Path $raiz 'skills') -Directory) {
        $alvo = Join-Path $destSkills $skill.Name
        if (Test-Nosso $alvo) { Remove-Item $alvo -Recurse -Force; Write-Passo "skill $($skill.Name)" }
    }
    foreach ($agente in Get-ChildItem (Join-Path $raiz 'agents') -Filter *.md) {
        $alvo = Join-Path $destAgents $agente.Name
        $conteudo = if (Test-Path $alvo) { [IO.File]::ReadAllText($alvo) } else { '' }
        if ($conteudo -match $regexAgente) { Remove-Item $alvo -Force; Write-Passo "agente $($agente.Name)" }
    }
    if (Test-Path $destHook) { Remove-Item $destHook -Recurse -Force; Write-Passo 'hook protege-segredos' }
    if (Test-Path $settings) { $cfg = Read-Settings; Remove-HookMetodo $cfg; Save-Settings $cfg }

    if (Test-Path $agConfig) {
        Write-Host "Removendo do Antigravity..." -ForegroundColor Cyan
        Remove-Skills $agSkills
        if (Test-Path $agMetodo) { Remove-Item $agMetodo -Recurse -Force; Write-Passo 'agentes e hook' }
        if ((Test-Path $agRegras) -and ([IO.File]::ReadAllText($agRegras) -match $regexRegras)) {
            Remove-Item $agRegras -Force; Write-Passo 'regras AGENTS.md'
        }
        if (Test-Path $agHooks) {
            $hk = Read-Json $agHooks
            if ($hk.PSObject.Properties.Name -contains $agChaveHook) {
                $hk.PSObject.Properties.Remove($agChaveHook)
                if (@($hk.PSObject.Properties).Count -eq 0) { Remove-Item $agHooks -Force } else { Save-Json $hk $agHooks }
                Write-Passo 'hook em hooks.json'
            }
        }
    }
    Write-Host "Pronto. Reinicie as sessões do Claude Code e do Antigravity." -ForegroundColor Green
    return
}

# ---------------------------------------------------------------- instalar
Write-Host "Instalando o Mutirão em $claude" -ForegroundColor Cyan
New-Item -ItemType Directory -Force $destSkills, $destAgents, $destHook | Out-Null
Remove-VersaoAntiga

# Skills
foreach ($skill in Get-ChildItem (Join-Path $raiz 'skills') -Directory) {
    $alvo = Join-Path $destSkills $skill.Name
    if ((Test-Path $alvo) -and -not (Test-Nosso $alvo) -and -not $Forcar) {
        Write-Warning "Já existe uma skill '$($skill.Name)' que não é do Mutirão. Pulei (use -Forcar para sobrescrever)."
        continue
    }
    if (Test-Path $alvo) { Remove-Item $alvo -Recurse -Force }
    Copy-Item $skill.FullName $alvo -Recurse
    [IO.File]::WriteAllText((Join-Path $alvo $marca), "Instalado pelo Mutirão a partir de $raiz`n", $utf8SemBom)
    Write-Passo "skill /$($skill.Name)"
}

# Agentes (a marca vai num comentário HTML no fim do arquivo)
foreach ($agente in Get-ChildItem (Join-Path $raiz 'agents') -Filter *.md) {
    $alvo = Join-Path $destAgents $agente.Name
    if ((Test-Path $alvo) -and -not $Forcar) {
        if ([IO.File]::ReadAllText($alvo) -notmatch $regexAgente) {
            Write-Warning "Já existe um agente '$($agente.Name)' que não é do Mutirão. Pulei (use -Forcar)."
            continue
        }
    }
    $texto = [IO.File]::ReadAllText($agente.FullName) + "`n<!-- mutirao:instalado -->`n"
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

# ---------------------------------------------------------------- Antigravity
if ($usarAntigravity) {
    Write-Host "Instalando no Antigravity em $agConfig" -ForegroundColor Cyan
    Install-Skills (Join-Path $raiz 'skills') $agSkills

    # Agentes (referência para as skills) e hook
    $agAgents = Join-Path $agMetodo 'agents'
    New-Item -ItemType Directory -Force $agAgents | Out-Null
    Copy-Item (Join-Path $raiz 'agents\*.md') $agAgents -Force
    Copy-Item $hookOrigem (Join-Path $agMetodo 'protege-segredos.sh') -Force
    Write-Passo "agentes de referência em $agAgents"

    # Regras globais: metodologia + regras pessoais
    if ((Test-Path $agRegras) -and -not $Forcar -and
        ([IO.File]::ReadAllText($agRegras) -notmatch $regexRegras)) {
        Write-Warning "Já existe $agRegras que não é do Mutirão. Pulei as regras (use -Forcar para sobrescrever)."
    } else {
        $regras = [IO.File]::ReadAllText((Join-Path $raiz 'regras\AGENTS.md'))
        if (Test-Path $RegrasPessoais) {
            $regras += "`n`n<!-- Regras pessoais copiadas de $RegrasPessoais. Edite lá e rode o Instalar.ps1 de novo. -->`n`n"
            $regras += [IO.File]::ReadAllText($RegrasPessoais)
            Write-Passo "regras pessoais de $RegrasPessoais"
        }
        [IO.File]::WriteAllText($agRegras, $regras, $utf8SemBom)
        Write-Passo "regras em $agRegras"
    }

    # Hook no hooks.json global (objeto com hooks nomeados)
    $hookAg = (Join-Path $agMetodo 'protege-segredos.sh') -replace '\\', '/'
    $modelo = [IO.File]::ReadAllText((Join-Path $raiz 'hooks\antigravity-hooks.json')) -replace '<CAMINHO>/protege-segredos.sh', $hookAg
    $novo = ($modelo | ConvertFrom-Json).$agChaveHook
    $hk = Read-Json $agHooks
    if ($hk.PSObject.Properties.Name -contains $agChaveHook) { $hk.PSObject.Properties.Remove($agChaveHook) }
    $hk | Add-Member -NotePropertyName $agChaveHook -NotePropertyValue $novo
    Save-Json $hk $agHooks
    Write-Passo "hook protege-segredos registrado em $agHooks"
} elseif (-not $SemAntigravity) {
    Write-Passo "Antigravity não encontrado (~\.gemini). Pulei essa parte."
}

Write-Host ""
Write-Host "Pronto. Abra uma sessão nova do Claude Code e digite /processo ou /novo-projeto." -ForegroundColor Green
if ($usarAntigravity) { Write-Host "No Antigravity, abra uma conversa nova e peça 'processo' ou 'novo-projeto'." -ForegroundColor Green }
Write-Host "Skills de terceiros recomendadas: docs\SKILLS-TERCEIROS.md" -ForegroundColor Green
