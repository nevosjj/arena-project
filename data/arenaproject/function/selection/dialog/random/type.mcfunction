############################################################
## Chiamata da arenaproject:selection/dialog/route/random ##
## Esecutore: il giocatore                                ##
## Macro: arenaproject:selection view.type (id)           ##
## Casuale del tipo: un'abilità a caso di quel tipo       ##
## (anche se il tipo era già scelto)                      ##
############################################################

# Feedback
tellraw @s [{"text":"CASUALE","color":"light_purple"},{"text":" > ","color":"dark_gray","bold":true},{"text":"Abilità uscita:","color":"gray"}]

data remove storage arenaproject:game_memory temporary
$data modify storage arenaproject:game_memory temporary.randomSelection.abilityType set value "$(id)"
function arenaproject:selection/insertion/select/random/pick_type

# Pulizia
scoreboard players reset #array_dim
data remove storage arenaproject:game_memory temporary

function arenaproject:selection/dialog/after_pick
