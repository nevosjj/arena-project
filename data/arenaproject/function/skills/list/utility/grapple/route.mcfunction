################################################################
## Chiamata da arenaproject:skills/list/utility/grapple/press ##
## Esecutore e posizione: il giocatore | Macro: ID            ##
################################################################

# Gancio piantato: si parte
$execute as @e[type=marker,tag=grapple.hook,tag=grapple.set,tag=!grapple.pulling,scores={ap.ID=$(ID)},limit=1] at @s run return run function arenaproject:skills/list/utility/grapple/pull with entity @s data
# Gancio in volo, o già in viaggio
$execute if entity @e[type=marker,tag=grapple.hook,scores={ap.ID=$(ID)}] run return fail

function arenaproject:skills/list/utility/grapple/init
