#############################################################
## Chiamata da animation/deaths/blood_burst/tick           ##
## Esecutore: il marker | Posizione: la testa (1.05 sopra) ##
## Bagliore ed esplosione: via testa e raggi, sangue       ##
## ovunque e i pezzi (blood_burst/gib). Poi via il marker  ##
#############################################################

particle flash{color:[1.0,0.85,0.8,1.0]} ~ ~ ~ 0 0 0 0 1 force
particle block{block_state:"minecraft:redstone_block"} ~ ~ ~ 0.4 0.4 0.4 0 90 force
particle dust{color:[0.55,0.0,0.02],scale:2.5} ~ ~ ~ 0.7 0.6 0.7 0 45 force
particle damage_indicator ~ ~ ~ 0.3 0.3 0.3 0.4 12 force
particle item{item:"minecraft:rotten_flesh"} ~ ~ ~ 0.2 0.2 0.2 0.25 15 force
playsound entity.generic.explode player @a ~ ~ ~ 1.2 1.4
playsound entity.slime.death player @a ~ ~ ~ 2 0.5
playsound block.honey_block.break player @a ~ ~ ~ 2 0.6
playsound entity.zombie.break_wooden_door player @a ~ ~ ~ 0.8 1.6

execute positioned ~ ~-1.05 ~ run kill @e[type=item_display,tag=death.bb_head,distance=..0.1]
execute positioned ~ ~-1.05 ~ run kill @e[type=item_display,tag=death.bb_ray,distance=..0.1]

# Budella, cervella, occhio, ossa
function arenaproject:animation/deaths/blood_burst/gib {item:"minecraft:beef",scale:0.55}
function arenaproject:animation/deaths/blood_burst/gib {item:"minecraft:beef",scale:0.45}
function arenaproject:animation/deaths/blood_burst/gib {item:"minecraft:porkchop",scale:0.5}
function arenaproject:animation/deaths/blood_burst/gib {item:"minecraft:rotten_flesh",scale:0.5}
function arenaproject:animation/deaths/blood_burst/gib {item:"minecraft:rotten_flesh",scale:0.45}
function arenaproject:animation/deaths/blood_burst/gib {item:"minecraft:mutton",scale:0.5}
function arenaproject:animation/deaths/blood_burst/gib {item:"minecraft:brain_coral_block",scale:0.32}
function arenaproject:animation/deaths/blood_burst/gib {item:"minecraft:brain_coral_block",scale:0.24}
function arenaproject:animation/deaths/blood_burst/gib {item:"minecraft:spider_eye",scale:0.4}
function arenaproject:animation/deaths/blood_burst/gib {item:"minecraft:bone",scale:0.45}

kill @s
