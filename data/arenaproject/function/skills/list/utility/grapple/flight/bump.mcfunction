######################################################################
## Chiamata da arenaproject:skills/list/utility/grapple/flight/tick ##
## Esecutore: il gancio | Macro: ID                                 ##
## Muro in anticipo: si ferma e cade. Nell'abilità vera qui va lo   ##
## Stordimento; nel prototipo solo suono e particelle               ##
######################################################################

data remove storage arenaproject:game_memory grapple_flight
data modify storage arenaproject:game_memory impulse set value {x:0.0d,y:0.0d,z:0.0d}
$execute as @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] run function arenaproject:skills/auxiliary/impulse/apply

$execute at @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] run playsound block.anvil.land player @a ~ ~ ~ 1 0.7
$execute at @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] run playsound entity.player.attack.knockback player @a ~ ~ ~ 2 0.6
$execute at @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] run particle crit ~ ~1 ~ 0.3 0.4 0.3 0.3 20 force
$function arenaproject:skills/list/utility/grapple/end {ID:$(ID)}
