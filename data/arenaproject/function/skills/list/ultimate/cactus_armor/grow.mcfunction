###################################################################################
## Chiamata da arenaproject:skills/list/ultimate/cactus_armor/tick, ogni 10 tick ##
## Esecutore e posizione: il caster                                              ##
## Macro: dati tecnici dell'abilità (growth)                                     ##
## Le spine crescono anche da sole                                               ##
###################################################################################

scoreboard players set @s ap.cactus.pulse 10
$scoreboard players add @s ap.cactus.spines $(growth)
function arenaproject:skills/list/ultimate/cactus_armor/stretch

particle block{block_state:"minecraft:cactus"} ~ ~0.9 ~ 0.3 0.4 0.3 0 3 force

# Pronto a sparare: raggio dello scoppio
execute if entity @s[tag=cactus_armor.ready] run function arenaproject:skills/list/ultimate/cactus_armor/ring
