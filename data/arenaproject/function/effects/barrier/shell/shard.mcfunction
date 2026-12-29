###########################################################
## Chiamata da arenaproject:tick/skills                  ##
## Esecutore: una scheggia | ap.temp: tick dalla rottura ##
###########################################################

scoreboard players add @s ap.temp 1
execute if score @s ap.temp matches 2 run data modify entity @s transformation set from entity @s data.a
execute if score @s ap.temp matches 2 run data merge entity @s {start_interpolation:0,interpolation_duration:4}
execute if score @s ap.temp matches 6 run data modify entity @s transformation set from entity @s data.b
execute if score @s ap.temp matches 6 run data merge entity @s {start_interpolation:0,interpolation_duration:6}
execute if score @s ap.temp matches 12 run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{scale:[0.01f,0.01f,0.01f]}}
execute if score @s ap.temp matches 15.. run function arenaproject:effects/barrier/shell/drop
