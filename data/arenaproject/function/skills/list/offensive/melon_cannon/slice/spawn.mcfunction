##################################################################################
## Chiamata da arenaproject:skills/list/offensive/melon_cannon/burst, tre volte ##
## Posizione e rotazione: il melone                                             ##
## Macro: from, to (direzione in gradi, rispetto al melone), teamID,            ##
## xp, duration, range                                                          ##
## Una fetta che schizza in su e ricade: solo display, si raccoglie             ##
## passandoci vicino                                                            ##
##################################################################################

$summon item_display ~ ~ ~ {Tags:["melon_cannon.part","melon_cannon.slice","melon_cannon.slice_new"],teleport_duration:1,brightness:{sky:15,block:15},item:{id:"minecraft:melon_slice",count:1},\
    transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.6f,0.6f,0.6f]},\
    data:{teamID:$(teamID),xp:$(xp),range:$(range),body:{plus:{face:0.3d,side:0.15d,snap:-0.301d},minus:{face:-0.3d,side:0.15d,snap:1.301d}}}}
$scoreboard players set @e[type=item_display,tag=melon_cannon.slice_new,distance=..1,limit=1] ap.temp $(duration)

$execute store result storage arenaproject:game_memory melon_slice.yaw int 1 run random value $(from)..$(to)
execute store result storage arenaproject:game_memory melon_slice.pitch int 1 run random value -75..-60
execute as @e[type=item_display,tag=melon_cannon.slice_new,distance=..1,limit=1] positioned as @s run function arenaproject:skills/list/offensive/melon_cannon/slice/launch with storage arenaproject:game_memory melon_slice
data remove storage arenaproject:game_memory melon_slice
