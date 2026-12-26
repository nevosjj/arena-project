########################################################################
## Chiamata da arenaproject:health/recap/heal/instant ||              ##
## arenaproject:health/recap/regen/pulse                              ##
## Macro: arenaproject:game_memory recap_heal (ID, who, what, damage) ##
## Somma la cura in players[].recap: healed (totale) e                ##
## heals [{who, what, damage}], damage = HP curati (stesso nome dei   ##
## colpi: li ordina la stessa funzione, health/recap/scan).           ##
## Senza score: può partire in mezzo a un'altra funzione              ##
########################################################################

# A round finito non conta, come i danni
execute if data storage arenaproject:game_memory round{ended:1b} run return 0

$execute unless data storage arenaproject:game_memory players[{ID:$(ID)}].recap run data modify storage arenaproject:game_memory players[{ID:$(ID)}].recap set value {total:0,count:0,hits:[]}
$execute unless data storage arenaproject:game_memory players[{ID:$(ID)}].recap.heals[{who:"$(who)",what:"$(what)"}] run data modify storage arenaproject:game_memory players[{ID:$(ID)}].recap.heals append value {who:"$(who)",what:"$(what)",damage:0}

$data modify storage arenaproject:game_memory players[{ID:$(ID)}].recap.heals[{who:"$(who)",what:"$(what)"}].damage set compute default integer {type:"minecraft:add",inputs:[{type:"minecraft:storage",storage:"arenaproject:game_memory",path:'players[{ID:$(ID)}].recap.heals[{who:"$(who)",what:"$(what)"}].damage',fallback:0},$(damage)]}
$data modify storage arenaproject:game_memory players[{ID:$(ID)}].recap.healed set compute default integer {type:"minecraft:add",inputs:[{type:"minecraft:storage",storage:"arenaproject:game_memory",path:"players[{ID:$(ID)}].recap.healed",fallback:0},$(damage)]}
