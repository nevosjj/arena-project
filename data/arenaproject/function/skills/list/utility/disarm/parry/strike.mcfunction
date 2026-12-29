#########################################################################
## Chiamata da parry/melee || parry/ability || parry/poison            ##
## Esecutore: chi è in guardia                                         ##
## Storage: arenaproject:game_memory disarm_parry (ID = chi ha causato ##
## il danno)                                                           ##
## Una parata: suoni, scintille, e via la spada dell'altro             ##
#########################################################################

# Anti-camp: è combattimento, come un colpo assorbito dalla barriera
function arenaproject:match/anticamp/reset

# Feedback
execute at @s run playsound item.shield.block player @a ~ ~ ~ 2 1.3
execute at @s run playsound block.anvil.land player @a ~ ~ ~ 0.7 1.9
execute at @s run playsound block.note_block.iron_xylophone player @a ~ ~ ~ 1.5 1.782
execute at @s run particle crit ~ ~1.1 ~ 0.4 0.4 0.4 0.5 25 force
execute at @s run particle electric_spark ~ ~1.1 ~ 0.3 0.3 0.3 0.6 14 force
execute at @s run function arenaproject:head_text/status {id:"parried",text:"PARATO",color:"#FFD75E"}

# Disarmo
execute store result storage arenaproject:game_memory disarm_parry.by int 1 run scoreboard players get @s ap.ID
function arenaproject:skills/list/utility/disarm/parry/read with storage arenaproject:game_memory disarm_parry
data remove storage arenaproject:game_memory disarm_parry
