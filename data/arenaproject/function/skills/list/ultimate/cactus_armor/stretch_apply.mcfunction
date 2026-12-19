########################################################################
## Chiamata da arenaproject:skills/list/ultimate/cactus_armor/stretch ##
## Esecutore: il caster (cactus_armor.current)                        ##
## Macro: arenaproject:game_memory cactus (length)                    ##
########################################################################

$execute as @e[type=block_display,tag=cactus_armor.spine,tag=!cactus_armor.flying] if score @s ap.ID = @a[tag=cactus_armor.current,limit=1] ap.ID run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{scale:[0.45f,$(length)f,0.45f]}}
