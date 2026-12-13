##########################################################
## Chiamata da match:events/start                       ##
## Inizio della selezione: abilita il trigger,          ##
## evoca gli NPC nelle stanze di spawn e apre l'Hub     ##
## a tutti i giocatori in partita                       ##
##########################################################

# Trigger dei pulsanti
scoreboard players enable @a[tag=in_game] ap.selection.nav

# NPC nelle stanze di spawn
function selection:npc/spawn with storage arenaproject:map_data/1v1 temporary

# Hub
execute as @a[tag=in_game] at @s run function selection:dialog/pages/hub
