############################################################
## Chiamata da arenaproject:outfit/execution              ##
## Macro: arenaproject:outfit temp (execution, ID)        ##
## Solo se è nel catalogo dei cosmetici di Arena: un nome ##
## sbagliato farebbe fallire la chiamata della macro in   ##
## animation/deaths/general/play                          ##
############################################################

$execute unless data storage arenaproject:cosmetics catalog[{id:"execution"}].choices[{id:"$(execution)"}] run return fail
$data modify storage arenaproject:game_memory players[{ID:$(ID)}].execution set value "$(execution)"
