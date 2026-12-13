#######################################################################
## Chiamata da arenaproject:skills/activations/trigger/raycast/setup ##
## Esecutore e posizione: il marker di controllo                     ##
## Orienta il marker come il caster e parte il raycast               ##
## di condizione (abilità che richiedono un bersaglio)               ##
#######################################################################

## Rimozione tag di targeting
tag @s remove new_condition_marker
execute rotated as @p[tag=condition.rotation.target] run tp @s ~ ~1.25 ~ ~ ~
tag @a[limit=1,sort=nearest,distance=..3,tag=condition.rotation.target] remove condition.rotation.target

## Trasferimento dati
data modify entity @s data set from storage arenaproject:game_memory temporary.condition

## Inizializzazione punteggio dal datapath
execute store result score @s ap.ID run data get entity @s data.ID
execute store result score @s ap.teamID run data get entity @s data.teamID
execute store result score @s ap.temp run data get entity @s data.skillRange 2.0

## Inizializzazione raycast ricorsivo
execute at @s run function arenaproject:skills/activations/trigger/raycast/recursion with entity @s data