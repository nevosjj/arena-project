########################################################################
## Chiamata da arenaproject:skills/auxiliary/destination_preview/show ##
## Macro: type, ID | Scrive il nome dell'abilità accanto a loro       ##
########################################################################

$data modify storage arenaproject:game_memory destination_preview.name set from storage arenaproject:game_memory players[{ID:$(ID)}].skills.$(type).meta.abilityName
