######################################################################
## Chiamata da slime_punch/tick || slime_punch/hit ||               ##
## arenaproject:skills/list/ultimate/phoenix_egg/reset              ##
## Esecutore: il caster                                             ##
## Fine del pugno carico (a segno, scaduto o perso): parte la       ##
## ricarica. La spinta resta fino al tick dopo (slime_punch.spent): ##
## il gioco la legge DOPO aver chiamato attack_hurt                 ##
######################################################################

tag @s remove slime_punch.active
tag @s add slime_punch.spent
scoreboard players reset @s ap.duration.utility
attribute @s minecraft:scale modifier remove arenaproject:slime_punch/growth

# Marker (non quello che sta per diventare il volo)
execute store result storage arenaproject:game_memory slime_end.ID int 1 run scoreboard players get @s ap.ID
function arenaproject:skills/list/utility/slime_punch/forget with storage arenaproject:game_memory slime_end
data remove storage arenaproject:game_memory slime_end

# Feedback
execute at @s run playsound entity.puffer_fish.blow_out voice @a ~ ~ ~ 2 0.9
execute at @s run playsound entity.slime.squish_small voice @a ~ ~ ~ 2 0.7
execute at @s run particle item_slime ~ ~1 ~ 0.3 0.5 0.3 0 15 force

# Ricarica
function arenaproject:skills/cooldowns/delayed/start {skillTYPE_txt:"utility",hotbarIndex:1}
function arenaproject:health/auxiliary/actionbar
