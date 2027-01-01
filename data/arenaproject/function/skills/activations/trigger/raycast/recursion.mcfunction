#####################################################################################
## Chiamata da arenaproject:skills/activations/trigger/raycast/init e da sé stessa ##
## Esecutore e posizione: il raycast | Macro: i suoi data (teamID)                 ##
## Ricorsione di controllo raycast: utente vs nemici (teamID).                     ##
#####################################################################################

## Caso base
execute if score @s ap.temp matches ..0 run return run function arenaproject:skills/activations/trigger/raycast/fail with entity @s data

## Muro
execute unless block ~ ~ ~ #arenaproject:skills/raycast run return run function arenaproject:skills/activations/trigger/raycast/fail with entity @s data

## Controllo nemico (non i morti in spettatore: in 2v2 restano in campo fino alla fine del round)
# Si guardano tutti i vicini, non solo il primo: un alleato accanto al nemico non lo copre
# Finché il più vicino è chi lancia (ap.ID) niente: un nemico attaccato alle spalle non si aggancia
$execute unless score @s ap.ID = @a[limit=1,sort=nearest,distance=..1.5,tag=in_game,gamemode=!spectator] ap.ID as @a[distance=..1.5,tag=in_game,gamemode=!spectator] unless score @s ap.teamID matches $(teamID) run tag @s add condition.enemy
execute if entity @a[tag=condition.enemy] run return run function arenaproject:skills/activations/trigger/raycast/success with entity @s data

## Teletrasporto
tp @s ^ ^ ^0.5

## temp--
scoreboard players remove @s ap.temp 1

## Richiamata
execute at @s run function arenaproject:skills/activations/trigger/raycast/recursion with entity @s data
