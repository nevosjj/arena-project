##################################################################
## Chiamata da arenaproject:skills/activations/flow/marker      ##
## Esecutore, posizione e rotazione: il caster                  ##
## Il melone è un item_display con i dati del marker: è insieme ##
## proiettile e grafica, e si muove da solo (melon_cannon/tick) ##
##################################################################

# Melone (0,64 del blocco vero), poco sotto gli occhi
execute anchored eyes positioned ^ ^ ^ positioned ~ ~-0.3 ~ run summon item_display ~ ~ ~ {Tags:["projectile","melon_cannon.part","melon_cannon.projectile","melon_cannon.new"],teleport_duration:1,item:{id:"minecraft:melon",count:1},\
    transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.64f,0.64f,0.64f]}}
data modify entity @e[type=item_display,tag=melon_cannon.new,distance=..4,limit=1] data set from entity @e[type=marker,tag=melon_cannon.marker,distance=..2,sort=nearest,limit=1] data

# Uccisione marker abilità
execute as @e[type=marker,tag=melon_cannon.marker,distance=..2,sort=nearest,limit=1] run function arenaproject:skills/list/offensive/melon_cannon/remove

# Feedback
playsound entity.generic.explode player @a ~ ~ ~ 0.6 1.6
playsound entity.firework_rocket.large_blast player @a ~ ~ ~ 1.5 0.6
playsound block.dispenser.launch player @a ~ ~ ~ 2 0.6
execute anchored eyes positioned ^ ^ ^1 run particle white_smoke ~ ~-0.3 ~ 0.15 0.15 0.15 0.04 10 force

# Lancio
execute as @e[type=item_display,tag=melon_cannon.new,distance=..4,limit=1] positioned as @s run function arenaproject:skills/list/offensive/melon_cannon/setup with entity @s data
