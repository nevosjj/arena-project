#################################################################
## Chiamata da arenaproject:skills/list/utility/grapple/init   ##
## Esecutore: l'ultimo pipistrello, che sta sempre sul gancio  ##
## L'incudine lo cavalca: così incudine e corda restano unite. ##
## Abbassata di 0,5: il passeggero sta sopra la testa          ##
#################################################################

execute at @s run summon item_display ~ ~ ~ {Tags:["grapple.part","grapple.anvil","grapple.new"],item:{id:"minecraft:anvil",count:1},\
    data:{spin:[[0.7071f,0f,0f,0.7071f],[1f,0f,0f,0f],[0.7071f,0f,0f,-0.7071f],[0f,0f,0f,1f]]},\
    transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,-0.5f,0f],scale:[0.6f,0.6f,0.6f]}}
execute at @s run scoreboard players operation @e[type=item_display,tag=grapple.anvil,tag=grapple.new,distance=..2] ap.ID = @s ap.ID
execute at @s run ride @e[type=item_display,tag=grapple.anvil,tag=grapple.new,distance=..2,limit=1] mount @s
