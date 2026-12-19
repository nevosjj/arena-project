##########################################################
## Chiamata da arenaproject:match/round/new ||          ##
## match/end/cancel || match/stand/start || lobby/close ##
## Toglie subito timer e giustiziamenti, senza effetti  ##
##########################################################

kill @e[type=marker,tag=death.timer]
kill @e[type=!mannequin,tag=death.part]
execute as @e[type=mannequin,tag=death.part] at @s run function arenaproject:animation/deaths/general/remove
