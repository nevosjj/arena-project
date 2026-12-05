##########################################################
## Chiamata da advancement selection:npc                ##
## Esecutore: il giocatore che ha cliccato l'NPC        ##
## Apre sempre l'Hub (solo durante la selezione)        ##
##########################################################

advancement revoke @s only selection:npc

execute unless entity @s[tag=selecting] run return fail
execute at @s run function selection:dialog/pages/hub
