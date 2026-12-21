##################################################################
## Chiamata da arenaproject:lobby/register/manual               ##
## Macro: id, name, kind, summary                               ##
## Aggiunge al manuale la scheda del tipo id (colore e icona da ##
## arenaproject:selection types) con le sue abilità, e al       ##
## catalogo delle scelte (picks_catalog) il gruppo del tipo.    ##
## I dati della partita si caricano un momento per copiarli,    ##
## poi tornano come prima: una partita in corso al              ##
## /reload tiene i suoi, a riposo non resta niente              ##
##################################################################

data remove storage arenaproject:manual saved
$data modify storage arenaproject:manual saved set from storage arenaproject:ability_data/$(id) skills

$function arenaproject:data/abilities/$(id)
$data modify storage arenaproject:manual left set from storage arenaproject:ability_data/$(id) skills

$data remove storage arenaproject:ability_data/$(id) skills
$execute if data storage arenaproject:manual saved run data modify storage arenaproject:ability_data/$(id) skills set from storage arenaproject:manual saved
data remove storage arenaproject:manual saved

$data modify storage arenaproject:manual type set from storage arenaproject:selection types.list[{id:"$(id)"}]
$data modify storage arenaproject:manual type.kind set value "$(kind)"
$data modify storage nevlobby:games list[-1].manual.sections[0].entries append value {name:"$(name)",summary:"$(summary)",entries:[]}
data modify storage nevlobby:games list[-1].manual.sections[0].entries[-1].color set from storage arenaproject:manual type.color
data modify storage nevlobby:games list[-1].manual.sections[0].entries[-1].icon set from storage arenaproject:manual type.icon
$data modify storage nevlobby:games list[-1].picks_catalog.groups append value {name:"$(name)",entries:[]}
data modify storage nevlobby:games list[-1].picks_catalog.groups[-1].color set from storage arenaproject:manual type.color
data modify storage nevlobby:games list[-1].picks_catalog.groups[-1].icon set from storage arenaproject:manual type.icon
function arenaproject:lobby/register/manual/ability with storage arenaproject:manual type
data remove storage arenaproject:manual type
data remove storage arenaproject:manual left
