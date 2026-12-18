#########################################################################
## Chiamata da arenaproject:skills/list/ultimate/cactus_shield/stretch ##
## Esecutore: il caster (cactus_shield.current)                        ##
## Macro: arenaproject:game_memory cactus (length)                     ##
#########################################################################

$execute as @e[type=block_display,tag=cactus_shield.spine,tag=!cactus_shield.flying] if score @s ap.ID = @a[tag=cactus_shield.current,limit=1] ap.ID run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{scale:[0.45f,$(length)f,0.45f]}}
