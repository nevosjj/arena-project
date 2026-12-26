#########################################################
## Chiamata da cactus_armor/grow || cactus_armor/bloom ##
## Esecutore e posizione: il caster, pronto a sparare  ##
## Cerchio a terra del raggio dello scoppio            ##
#########################################################

tag @s add cactus_armor.current
execute as @e[type=marker,tag=cactus_armor.marker] if score @s ap.ID = @a[tag=cactus_armor.current,limit=1] ap.ID positioned ~ ~0.1 ~ run function arenaproject:skills/auxiliary/ground_ring/show with entity @s data
tag @s remove cactus_armor.current
