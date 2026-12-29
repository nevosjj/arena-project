########################################################################
## Chiamata da arenaproject:skills/list/offensive/burning_breath/init ##
## Esecutore e posizione: il marker | Rotazione: il caster            ##
## Subito: spirale di cenere e danno iniziale, in tutto il cono.      ##
## Poi il marker resta e le fiamme partono (burning_breath/tick)      ##
## Punteggi del marker:                                               ##
## ap.duration.offensive -> tick passati                              ##
## ap.counter.offensive  -> tick al prossimo colpo delle fiamme       ##
## ap.temp2              -> punti della spirale già accesi            ##
########################################################################

# Il marker prende la visuale del caster (pitch compreso): il cono resta fermo lì
tp @s ~ ~ ~ ~ ~
tag @s add burning_breath.ready
scoreboard players set @s ap.duration.offensive 0
scoreboard players set @s ap.temp2 0
execute store result score @s ap.counter.offensive run data get entity @s data.interval

# Forma, e raggio che contiene l'intero cono (per la selezione dei bersagli)
function arenaproject:skills/list/offensive/burning_breath/load
data modify entity @s data.range set compute default float arenaproject:skills/freeze_breath/select_range

# Cenere: disegna la spirale e trova il primo muro (blockedAt)
function arenaproject:skills/list/offensive/burning_breath/ash
data modify entity @s data.blockedAt set from storage arenaproject:game_memory tempFreezingBreath.blockedAt

# Danno iniziale
data modify storage arenaproject:game_memory tempFreezingBreath.power set from entity @s data.power
function arenaproject:skills/list/offensive/burning_breath/damage/sweep

# Le fiamme non toccano le evocazioni: per loro solo il danno iniziale
data modify entity @s data.ignoreSummons set value 1b

data remove storage arenaproject:game_memory tempFreezingBreath
