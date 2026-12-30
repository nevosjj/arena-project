#####################################################################
## Chiamata da arenaproject:skills/list/ultimate/phoenix_egg/hatch ##
## Esecutore: il giocatore che rinasce                             ##
## Posizione: 1 blocco sotto la base dell'uovo, cioè i piedi di    ##
## chi lo ha evocato                                               ##
## Macro: dati tecnici dell'abilità (rebirthHealth,                ##
## weaknessPower, weaknessDuration)                                ##
## Torna in gioco anche se nel frattempo la sua squadra ha vinto   ##
## il round (l'ultimo nemico è morto durante l'attesa)             ##
#####################################################################

# Di nuovo in vita, sull'uovo
tag @s remove phoenix_egg.rebirth
tag @s remove round.dead
scoreboard players reset @s ap.killer
execute store result storage arenaproject:game_memory recap.ID int 1 run scoreboard players get @s ap.ID
function arenaproject:health/recap/spare with storage arenaproject:game_memory recap
data remove storage arenaproject:game_memory recap
gamemode adventure @s
tp @s ~ ~ ~
title @s clear

# Effetti arrivati con il colpo mortale
execute at @s run function arenaproject:skills/list/ultimate/phoenix_egg/reset

# Vita: rebirthHealth% della massima, almeno 1
$execute store result score @s ap.stat.current_health run compute entity @s integer {type:"minecraft:max",inputs:[1,{type:"minecraft:div",left:{type:"minecraft:mul",inputs:[{type:"minecraft:score",score:"ap.stat.max_health",target:{type:"context",target:"this"},fallback:0},$(rebirthHealth)]},right:100}]}

# Di nuovo in combattimento (XP, oggetti)
tag @s add energy.activated

# Debolezza
$function arenaproject:effects/weakness/apply {power:$(weaknessPower),duration:$(weaknessDuration)}

# Registrazione
execute unless data storage arenaproject:game_memory round{ended:1b} run function arenaproject:recording/timestamps/rebirth

# Feedback
tellraw @a[predicate=arenaproject:in_arena] [\
    {"atlas":"minecraft:items","sprite":"item/gunpowder"},{"text":" "},\
    {"selector":"@s","color":"gold"},\
    {"text":" è rinato dall'Uovo di fenice!","color":"gray"}]
function arenaproject:match/display/update
function arenaproject:health/auxiliary/actionbar
