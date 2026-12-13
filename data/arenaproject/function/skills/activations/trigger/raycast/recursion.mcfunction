#####################################################################################
## Chiamata da arenaproject:skills/activations/trigger/raycast/init e da sé stessa ##
## Esecutore e posizione: il raycast | Macro: i suoi data                          ##
## Ricorsione di controllo raycast: utente vs nemici (teamID).                     ##
#####################################################################################

## Caso base
execute if score @s ap.temp matches ..0 run return run function arenaproject:skills/activations/trigger/raycast/fail with entity @s data

## Muro
execute unless block ~ ~ ~ #arenaproject:skills/raycast run return run function arenaproject:skills/activations/trigger/raycast/fail with entity @s data

## Controllo nemico
execute if entity @a[limit=1,sort=nearest,distance=..1.5,tag=in_game] \
    unless score @s ap.teamID = @a[limit=1,sort=nearest,distance=..1.5,tag=in_game] ap.teamID run \ 
    return run function arenaproject:skills/activations/trigger/raycast/success with entity @s data

## Teletrasporto
tp @s ^ ^ ^0.5

## temp--
scoreboard players remove @s ap.temp 1

## Richiamata
execute at @s run function arenaproject:skills/activations/trigger/raycast/recursion with entity @s data
