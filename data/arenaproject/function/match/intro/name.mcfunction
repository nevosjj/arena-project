##########################################################
## Chiamata da arenaproject:match/intro/start           ##
## Esecutore: un giocatore della squadra                ##
## Macro: team (1 o 2)                                  ##
## Aggiunge il suo nome (così com'è) alla riga della    ##
## squadra in arenaproject:stand intro.line<team>.      ##
## Nome preso come in health/deaths/health: loot        ##
## player_name nello slot 0 dell'ender chest            ##
##########################################################

loot replace entity @s enderchest.0 loot arenaproject:animation/player_name
$execute if data storage arenaproject:stand intro.line$(team).extra[0] run data modify storage arenaproject:stand intro.line$(team).extra append value " & "
$data modify storage arenaproject:stand intro.line$(team).extra append from entity @s EnderItems[0].components."minecraft:custom_name".hover_event.name
item replace entity @s enderchest.0 with air
