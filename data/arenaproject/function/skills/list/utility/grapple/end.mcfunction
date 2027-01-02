##########################################################
## Chiamata da grapple/snap || grapple/hook/tick ||     ##
## grapple/flight/arrive || grapple/flight/bump         ##
## Esecutore: il gancio | Macro: ID                     ##
## Fine: il giocatore torna normale, via gancio e corda ##
##########################################################

$execute as @a[scores={ap.ID=$(ID)}] run function arenaproject:skills/list/utility/grapple/flight/stop
$execute as @e[tag=grapple.part,scores={ap.ID=$(ID)}] run function arenaproject:skills/list/utility/grapple/remove
