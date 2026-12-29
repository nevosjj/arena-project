#############################################################################
## Chiamata da arenaproject:skills/list/utility/disarm/setup               ##
## Posizione: il caster | Macro: ID                                        ##
## Segno della guardia: due spade col luccichio che si incrociano davanti  ##
## al petto. billboard vertical e translation in avanti: ognuno le vede    ##
## dal suo lato, da qualsiasi parte guardi. Per chi è in guardia, in prima ##
## persona, restano dietro la telecamera. Nascono dritte, le incrocia      ##
## guard/tick. summon.part: le tolgono anche il nuovo round e la fine      ##
## della partita                                                           ##
#############################################################################

$summon item_display ~ ~1 ~ {Tags:["summon.part","disarm.blade","disarm.new"],data:{ID:$(ID)},billboard:"vertical",teleport_duration:1,brightness:{sky:15,block:15},item:{id:"minecraft:iron_sword",count:1,components:{"minecraft:enchantment_glint_override":true}},\
    transformation:{left_rotation:[0f,0f,-0.3827f,0.9239f],right_rotation:[0f,0f,0f,1f],translation:[0f,0.1f,0.78f],scale:[1.1f,1.1f,1.1f]}}
execute as @e[type=item_display,tag=disarm.new,distance=..2] run data modify entity @s data.cross set value [0f,0f,0f,1f]
tag @e[type=item_display,tag=disarm.new,distance=..2] remove disarm.new
$summon item_display ~ ~1 ~ {Tags:["summon.part","disarm.blade","disarm.new"],data:{ID:$(ID)},billboard:"vertical",teleport_duration:1,brightness:{sky:15,block:15},item:{id:"minecraft:iron_sword",count:1,components:{"minecraft:enchantment_glint_override":true}},\
    transformation:{left_rotation:[0f,0f,-0.3827f,0.9239f],right_rotation:[0f,0f,0f,1f],translation:[0f,0.1f,0.74f],scale:[1.1f,1.1f,1.1f]}}
execute as @e[type=item_display,tag=disarm.new,distance=..2] run data modify entity @s data.cross set value [0f,0f,-0.7071f,0.7071f]
tag @e[type=item_display,tag=disarm.new,distance=..2] remove disarm.new
