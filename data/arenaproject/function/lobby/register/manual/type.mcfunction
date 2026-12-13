##########################################################
## Chiamata da arenaproject:lobby/register/manual       ##
## Macro: id, color, kind                               ##
## Aggiunge al manuale le abilità del tipo id. I dati   ##
## della partita si caricano un momento per copiarli,   ##
## poi tornano come prima: una partita in corso al      ##
## /reload tiene i suoi, a riposo non resta niente      ##
##########################################################

data remove storage arenaproject:manual saved
$data modify storage arenaproject:manual saved set from storage arenaproject:ability_data/$(id) skills

$function arenaproject:match/storages/abilities/$(id)
$data modify storage arenaproject:manual left set from storage arenaproject:ability_data/$(id) skills

$data remove storage arenaproject:ability_data/$(id) skills
$execute if data storage arenaproject:manual saved run data modify storage arenaproject:ability_data/$(id) skills set from storage arenaproject:manual saved
data remove storage arenaproject:manual saved

$function arenaproject:lobby/register/manual/ability {color:"$(color)",kind:"$(kind)"}
data remove storage arenaproject:manual left
