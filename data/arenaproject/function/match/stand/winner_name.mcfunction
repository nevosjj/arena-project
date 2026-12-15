##########################################################
## Chiamata da arenaproject:match/end/win               ##
## Esecutore: un vincitore (game.winner)                ##
## Salva il suo nome in arenaproject:stand winners, per ##
## il mannequin dello stand della vittoria (il cleanup  ##
## toglie game.winner prima che serva)                  ##
##########################################################

loot replace entity @s enderchest.0 loot arenaproject:animation/player_name
data modify storage arenaproject:stand winners append from entity @s EnderItems[0].components."minecraft:custom_name".hover_event.name
item replace entity @s enderchest.0 with air
