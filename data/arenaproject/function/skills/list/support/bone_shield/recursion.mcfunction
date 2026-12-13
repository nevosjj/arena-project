###################################################################################
## Chiamata da arenaproject:skills/list/support/bone_shield/setup e da sé stessa ##
## Esecutore: il marker dell'abilità | Macro: i suoi data                        ##
## Evoca i teschi ruotando attorno al caster.                                    ##
###################################################################################

scoreboard players add @s ap.temp 1

$summon block_display ^ ^ ^2 {NoGravity:1b,Rotation:[$(boneDegreesRot)f,0f],Tags:["bone_shield.visual","bone_shield.id$(ID)"],data:{ID:$(ID),abilityName:$(abilityName)}, \
    teleport_duration:1,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.5f,0.5f,0.5f]}, \
        block_state:{id:"minecraft:skeleton_skull"}}
$tp @s ~ ~ ~ ~$(boneDegrees) ~

# Riottenimento variabile per poter evocare le block_display con la giusta rotazione da un punto all'altro.
scoreboard players operation @s ap.temp3 += @s ap.temp2
execute store result entity @s data.boneDegreesRot int 1.0 run scoreboard players get @s ap.temp3

$execute if score @s ap.temp matches $(count).. run return run function arenaproject:skills/list/support/bone_shield/recursion_end with entity @s data
$execute if score @s ap.temp matches ..$(count) at @s run return run function arenaproject:skills/list/support/bone_shield/recursion with entity @s data
