######################################################################
## Chiamata da arenaproject:skills/list/utility/grapple/flight/tick ##
## Esecutore: il gancio | Macro: ID                                 ##
## Arrivo: resta un po' di slancio. Contro un muro diventa un       ##
## saltino, che fa salire sul bordo se è a portata                  ##
######################################################################

data remove storage arenaproject:game_memory grapple_flight
execute store result storage arenaproject:game_memory impulse.x double 0.00035 run data get entity @s data.v.x 1000
execute store result storage arenaproject:game_memory impulse.z double 0.00035 run data get entity @s data.v.z 1000
data modify storage arenaproject:game_memory impulse.y set value 0.0d
execute if entity @s[tag=grapple.wall] run data modify storage arenaproject:game_memory impulse.y set value 0.45d
$execute as @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] run function arenaproject:skills/auxiliary/impulse/apply

$execute at @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] run playsound item.lead.untied player @a ~ ~ ~ 1.5 0.9
$execute at @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] run playsound entity.breeze.land player @a ~ ~ ~ 1.5 1
$function arenaproject:skills/list/utility/grapple/end {ID:$(ID)}
