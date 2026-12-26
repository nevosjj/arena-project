######################################################################
## Chiamata da arenaproject:health/regeneration/add                 ##
## Macro: arenaproject:game_memory recap_heal (ID, who, what, left) ##
## Mette la fonte in coda in players[].regen: la pool è una sola,   ##
## la coda dice di chi sono gli HP che restano                      ##
######################################################################

$data modify storage arenaproject:game_memory players[{ID:$(ID)}].regen append value {who:"$(who)",what:"$(what)",left:$(left)}
