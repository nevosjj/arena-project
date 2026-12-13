###########################################################
## Chiamata da arenaproject:recording/timestamps/*       ##
## Esecutore: un giocatore                               ##
## Mette il suo nome in arenaproject:match_recorder name ##
###########################################################

loot replace entity @s enderchest.0 loot arenaproject:recording/player_name
data modify storage arenaproject:match_recorder name set from entity @s EnderItems[0].components."minecraft:custom_name".hover_event.name
