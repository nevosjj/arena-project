##################################################################
## Chiamata da grapple/launch/start || grapple/drag/launch      ##
## Esecutore e posizione: chi vola (caster o nemico agganciato) ##
## La spinta. Attrito a terra spento per i primi tick, se no la ##
## partenza dal suolo ne perde metà (lo rimette launch/ground). ##
## Il resto lo toglie launch/stop                               ##
##################################################################

function arenaproject:skills/list/utility/grapple/launch/stop
tag @s add grapple.flying
attribute @s minecraft:air_drag_modifier modifier add arenaproject:grapple/flight -0.5 add_multiplied_total
attribute @s minecraft:friction_modifier modifier add arenaproject:grapple/flight -1 add_multiplied_total
function arenaproject:skills/auxiliary/impulse/apply

playsound item.trident.riptide_3 player @a ~ ~ ~ 1.5 1.1
playsound item.crossbow.loading_end player @a ~ ~ ~ 2 0.6
playsound entity.breeze.jump player @a ~ ~ ~ 1.5 0.9
particle cloud ~ ~0.2 ~ 0.3 0.05 0.3 0.15 25 force
