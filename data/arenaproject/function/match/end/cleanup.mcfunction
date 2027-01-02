#####################################################################
## Chiamata da arenaproject:match/end/win ||                       ##
## arenaproject:match/end/cancel                                   ##
## Esecutore: qualsiasi, una sola volta per partita                ##
## Pulisce tutto ciò che c'è da pulire dopo una partita: prima     ##
## ogni giocatore (arenaproject:match/end/player), poi il resto.   ##
## Gira anche se in partita non è rimasto nessuno online: se no la ##
## partita dopo comincerebbe con il round già finito               ##
#####################################################################

# Sidebar
# Impostare in modo tale che mostri il vincitore con colori intermittenti
scoreboard objectives setdisplay sidebar

# Stopwatches (eccetto arenaproject:match/win_break)
stopwatch remove arenaproject:match/break
stopwatch remove arenaproject:match/sound
stopwatch remove arenaproject:match/overtime
stopwatch remove arenaproject:match/round_break

# Uccisione entità
function arenaproject:summon/cleanup
# I giustiziamenti (death.part) restano: li toglie animation/deaths/general/clean allo stand
# Solo nella dimensione di Arena (distance=0..), da qualsiasi contesto
# Rampino (prima dei marker: toglie anche i loro score)
execute as @e[tag=grapple.part] run function arenaproject:skills/list/utility/grapple/remove
execute in arenaproject:world run kill @e[type=marker,distance=0..,tag=!nevlobby.melody,tag=!death.part]
execute in arenaproject:world run kill @e[type=block_display,distance=0..,tag=!nevlobby.melody.part,tag=!death.part]
execute as @e[type=item_display,tag=melon_cannon.part] run function arenaproject:skills/list/offensive/melon_cannon/remove
function arenaproject:selection/npc/remove

# Giocatori: inventario, squadra, energia, attributi, stato abilità, tag (stessa funzione del rientro dopo un'uscita)
execute as @a[tag=in_game] run function arenaproject:match/end/player

# Effetto di rigenerazione dopo la redistribuzione di vita
effect give @a[tag=in_game] regeneration 10 10 true

## Squadre
team remove ap.team1
team remove ap.team2

## Obiettivi
# Non qui: arenaproject:match/end/reset_scores, chiamata subito dopo questa


## STORAGE

# Recorder
data remove storage arenaproject:match_recorder actual_match

# Dati mappa
data remove storage arenaproject:map_data current
data remove storage arenaproject:map_data list

# Impostazione match
data remove storage arenaproject:match_data mode
data remove storage arenaproject:match_data id

# Memoria partita
# Tutte le chiavi: vuoto, lo storage sparisce
data remove storage arenaproject:game_memory players
data remove storage arenaproject:game_memory temporary
data remove storage arenaproject:game_memory temporary_exp
data remove storage arenaproject:game_memory animationTemp
data remove storage arenaproject:game_memory round
data remove storage arenaproject:game_memory adminOff
data remove storage arenaproject:game_memory broodmother
data remove storage arenaproject:game_memory phoenix
data remove storage arenaproject:game_memory bezier
data remove storage arenaproject:game_memory sword
data remove storage arenaproject:game_memory cookieTemp
data remove storage arenaproject:game_memory tempFreezingBreath
data remove storage arenaproject:game_memory motion
data remove storage arenaproject:game_memory targetSource
data remove storage arenaproject:game_memory summonHealth
data remove storage arenaproject:game_memory damageFeedback
data remove storage arenaproject:game_memory healFeedback
data remove storage arenaproject:game_memory regen
data remove storage arenaproject:game_memory displayTime
data remove storage arenaproject:game_memory xpStats

data remove storage arenaproject:ability_data/offensive skills
data remove storage arenaproject:ability_data/support skills
data remove storage arenaproject:ability_data/utility skills
data remove storage arenaproject:ability_data/ultimate skills

# Selezione (pagina e tipi)
function arenaproject:selection/phase/clean

## Tag finale
tag @a[tag=in_game] remove in_game