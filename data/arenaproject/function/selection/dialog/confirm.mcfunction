#############################################################
## Chiamata da arenaproject:selection/dialog/route/confirm ##
## Esecutore: il giocatore                                 ##
## Macro: arenaproject:selection view.type (id, index)     ##
## Salva l'abilità con la stessa macro della scelta        ##
## casuale (arenaproject:selection/insertion/select/macro) ##
#############################################################

$execute unless data storage arenaproject:ability_data/$(id) skills[$(index)] run return run function arenaproject:selection/dialog/release

data remove storage arenaproject:game_memory temporary
$data modify storage arenaproject:game_memory temporary set value {skill_type_str:"$(id)",skill_id:$(index)}
execute store result storage arenaproject:game_memory temporary.ID int 1 run scoreboard players get @s ap.ID

# Feedback
playsound block.note_block.pling ui @s ~ ~ ~ 1 1.25

function arenaproject:selection/insertion/select/macro with storage arenaproject:game_memory temporary
function arenaproject:selection/dialog/after_pick
