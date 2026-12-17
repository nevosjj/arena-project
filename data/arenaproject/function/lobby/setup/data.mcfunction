##########################################################
## Chiamata da arenaproject:lobby/setup                 ##
## Macro: nevlobby:outbox request (mode)                ##
## Dati della modalità in arenaproject:match_data mode, ##
## mappe in arenaproject:map_data list, potenziamenti   ##
## (dopo la modalità: scrivono dentro mode). Il nome    ##
## della modalità resta in arenaproject:match_data id   ##
##########################################################

$function arenaproject:data/modes/$(mode)
$function arenaproject:data/maps/$(mode)
$function arenaproject:data/powerups/$(mode)
$data modify storage arenaproject:match_data id set value "$(mode)"
