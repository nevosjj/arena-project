####################################################################
## Chiamata da arenaproject:skills/list/utility/grapple/hook/tick ##
## Esecutore e posizione: il gancio                               ##
## Macro: i suoi data (ID, gravity)                               ##
## Gravità, 4 passi (meno di 0,4 blocchi l'uno: non salta i       ##
## blocchi) con la ricerca di un nemico ogni due, rotazione       ##
####################################################################

$scoreboard players remove @s ap.motion.y1 $(gravity)
execute store result storage arenaproject:game_memory grapple_step.x double 0.00025 run scoreboard players get @s ap.motion.x1
execute store result storage arenaproject:game_memory grapple_step.y double 0.00025 run scoreboard players get @s ap.motion.y1
execute store result storage arenaproject:game_memory grapple_step.z double 0.00025 run scoreboard players get @s ap.motion.z1
function arenaproject:skills/list/utility/grapple/hook/step with storage arenaproject:game_memory grapple_step
execute unless entity @s[tag=grapple.set] at @s run function arenaproject:skills/list/utility/grapple/hook/step with storage arenaproject:game_memory grapple_step
execute unless entity @s[tag=grapple.set] at @s positioned ~ ~-0.9 ~ run function arenaproject:skills/list/utility/grapple/hook/search
execute unless entity @s[tag=grapple.set] unless entity @s[tag=grapple.parried] at @s run function arenaproject:skills/list/utility/grapple/hook/step with storage arenaproject:game_memory grapple_step
execute unless entity @s[tag=grapple.set] unless entity @s[tag=grapple.parried] at @s run function arenaproject:skills/list/utility/grapple/hook/step with storage arenaproject:game_memory grapple_step
execute unless entity @s[tag=grapple.set] unless entity @s[tag=grapple.parried] at @s positioned ~ ~-0.9 ~ run function arenaproject:skills/list/utility/grapple/hook/search
data remove storage arenaproject:game_memory grapple_step
execute if entity @s[tag=grapple.parried] at @s run return run function arenaproject:skills/list/utility/grapple/snap with entity @s data
execute if entity @s[tag=grapple.set] run return 0

scoreboard players remove @s ap.duration.utility 1
execute if score @s ap.duration.utility matches ..0 run scoreboard players set @s ap.duration.utility 3
$execute if score @s ap.duration.utility matches 3 as @e[type=item_display,tag=grapple.anvil,scores={ap.ID=$(ID)},limit=1] at @s run function arenaproject:skills/list/utility/grapple/hook/roll
