#####################################################################
## Chiamata da arenaproject:skills/list/utility/grapple/drag/start ##
## Esecutore: il gancio | Macro: ID, player (chi vola)             ##
#####################################################################

$function arenaproject:skills/list/utility/grapple/launch/measure {ID:$(ID),player:$(player)}
function arenaproject:skills/list/utility/grapple/launch/vector
$execute as @a[tag=in_game,scores={ap.ID=$(player)},limit=1] at @s run function arenaproject:skills/list/utility/grapple/launch/player
