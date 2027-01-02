######################################################################
## Chiamata da arenaproject:skills/list/utility/grapple/flight/tick ##
## Esecutore: il gancio | Macro: ID, speed                          ##
## Un altro tick di viaggio: la velocità si rimette ogni volta      ##
## verso l'arrivo, così i tasti di movimento non fanno deviare      ##
######################################################################

$data modify storage arenaproject:game_memory grapple_flight.speed set value $(speed)f
data modify storage arenaproject:game_memory impulse.x set compute default float arenaproject:skills/grapple/x
data modify storage arenaproject:game_memory impulse.y set compute default float arenaproject:skills/grapple/y
data modify storage arenaproject:game_memory impulse.z set compute default float arenaproject:skills/grapple/z
data remove storage arenaproject:game_memory grapple_flight
# Ultima direzione, per lo slancio all'arrivo
data modify entity @s data.v set from storage arenaproject:game_memory impulse

$execute as @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] run function arenaproject:skills/auxiliary/impulse/apply
$execute at @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] run particle cloud ~ ~0.9 ~ 0.15 0.3 0.15 0.01 2 force
