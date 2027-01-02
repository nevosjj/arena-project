##################################################################
## Chiamata da launch/start || launch/tick || drag/launch       ##
## Esecutore: il gancio | Macro: ID, player (ap.ID di chi vola) ##
## Posizioni di chi vola (p) e dell'arrivo (t) in storage       ##
## grapple_flight, distanza in ap.temp3 (millesimi di blocco)   ##
##################################################################

$data modify storage arenaproject:game_memory grapple_flight.px set from entity @a[tag=in_game,scores={ap.ID=$(player)},limit=1] Pos[0]
$data modify storage arenaproject:game_memory grapple_flight.py set from entity @a[tag=in_game,scores={ap.ID=$(player)},limit=1] Pos[1]
$data modify storage arenaproject:game_memory grapple_flight.pz set from entity @a[tag=in_game,scores={ap.ID=$(player)},limit=1] Pos[2]
$data modify storage arenaproject:game_memory grapple_flight.tx set from entity @e[type=marker,tag=grapple.dock,scores={ap.ID=$(ID)},limit=1] Pos[0]
$data modify storage arenaproject:game_memory grapple_flight.ty set from entity @e[type=marker,tag=grapple.dock,scores={ap.ID=$(ID)},limit=1] Pos[1]
$data modify storage arenaproject:game_memory grapple_flight.tz set from entity @e[type=marker,tag=grapple.dock,scores={ap.ID=$(ID)},limit=1] Pos[2]
execute store result score @s ap.temp3 run compute default float arenaproject:skills/grapple/distance 1000
