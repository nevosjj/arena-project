#######################################################################
## Chiamata da arenaproject:skills/activations/trigger/general/setup ##
## Esecutore e posizione: il caster                                  ##
## Macro: temporary.condition (skillTYPE_txt, ID, teamID,            ##
##        skillRange)                                                ##
## Smista sulla condizione dell'abilità: RAYCAST || AREA.            ##
## Ogni ramo prepara da sé ciò che gli serve (marker, tag).          ##
#######################################################################

## Raycast
$execute if entity @s[tag=$(skillTYPE_txt).condition.raycast] run \
    return run function arenaproject:skills/activations/trigger/raycast/setup with storage arenaproject:game_memory temporary.condition

## Area
$execute if entity @s[tag=$(skillTYPE_txt).condition.area] run \
    return run function arenaproject:skills/activations/trigger/area/init with storage arenaproject:game_memory temporary.condition
