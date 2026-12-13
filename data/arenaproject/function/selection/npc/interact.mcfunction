##########################################################
## Chiamata da advancement arenaproject:selection/npc   ##
## Esecutore: il giocatore che ha cliccato l'NPC        ##
## Apre sempre l'Hub (solo durante la selezione)        ##
##########################################################

advancement revoke @s only arenaproject:selection/npc

execute unless entity @s[tag=selecting] run return fail
execute at @s run function arenaproject:selection/dialog/pages/hub
