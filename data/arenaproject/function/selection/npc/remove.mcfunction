#####################################################################################
## Chiamata da arenaproject:selection/phase/stop || arenaproject:match/end/cleanup ##
## Rimuove mannequin e interaction degli NPC                                       ##
## Il mannequin viene prima portato sotto il mondo,                                ##
## così non si vede l'animazione di morte                                          ##
#####################################################################################

execute as @e[type=mannequin,tag=selection.npc] at @s run tp @s ~ -1000 ~
kill @e[tag=selection.npc]
