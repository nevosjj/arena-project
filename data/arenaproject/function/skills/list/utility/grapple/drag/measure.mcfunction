####################################################################
## Chiamata da arenaproject:skills/list/utility/grapple/drag/tick ##
## Esecutore: il gancio | Macro: i suoi data (ID, victim)         ##
## Distanza tra i due in ap.temp3 (millesimi di blocco)           ##
####################################################################

$data modify storage arenaproject:game_memory grapple_flight.px set from entity @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] Pos[0]
$data modify storage arenaproject:game_memory grapple_flight.py set from entity @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] Pos[1]
$data modify storage arenaproject:game_memory grapple_flight.pz set from entity @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] Pos[2]
$data modify storage arenaproject:game_memory grapple_flight.tx set from entity @a[tag=in_game,scores={ap.ID=$(victim)},limit=1] Pos[0]
$data modify storage arenaproject:game_memory grapple_flight.ty set from entity @a[tag=in_game,scores={ap.ID=$(victim)},limit=1] Pos[1]
$data modify storage arenaproject:game_memory grapple_flight.tz set from entity @a[tag=in_game,scores={ap.ID=$(victim)},limit=1] Pos[2]
execute store result score @s ap.temp3 run compute default float arenaproject:skills/grapple/distance 1000
data remove storage arenaproject:game_memory grapple_flight
