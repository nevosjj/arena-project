######################################################################
## Chiamata da arenaproject:skills/list/utility/grapple/hook/attach ##
## Esecutore: il gancio | Macro: i suoi data (ID, window)           ##
######################################################################

$execute as @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] run function arenaproject:skills/list/utility/grapple/ready {time:$(window)}
