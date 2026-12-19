########################################################################
## Chiamata da arenaproject:powerup/logic/preview_tick || logic/tick  ##
## Esecutore e posizione: il marker della pozione                     ##
## I suoi data: dust (colore), dustTo (colore finale del rimbalzo)    ##
## Cerchio a terra di raggio 2.5, e ogni 80 tick un secondo cerchio   ##
## che salta e rimbalza tre volte, sempre più basso (come il Portale) ##
## ap.temp2        -> angolo del cerchio a terra (0-44)               ##
## ap.powerup.ring -> tick del cerchio che rimbalza (0-79)            ##
########################################################################

data modify storage arenaproject:game_memory powerup_ring set from entity @s data

# Cerchio a terra: 8 punti che girano di 9 gradi a tick
scoreboard players add @s ap.temp2 9
execute if score @s ap.temp2 matches 45.. run scoreboard players set @s ap.temp2 0
execute store result storage arenaproject:game_memory powerup_ring.spin int 1 run scoreboard players get @s ap.temp2
function arenaproject:powerup/ring/circle with storage arenaproject:game_memory powerup_ring

# Cerchio che rimbalza
execute store result storage arenaproject:game_memory powerup_ring.tick int 1 run scoreboard players add @s ap.powerup.ring 1
execute if score @s ap.powerup.ring matches 1..28 run function arenaproject:powerup/ring/bounce {start:0,length:28,height:2.5}
execute if score @s ap.powerup.ring matches 29..46 run function arenaproject:powerup/ring/bounce {start:28,length:18,height:1.0}
execute if score @s ap.powerup.ring matches 47..58 run function arenaproject:powerup/ring/bounce {start:46,length:12,height:0.45}
execute if score @s ap.powerup.ring matches 59..66 run function arenaproject:powerup/ring/bounce {start:58,length:8,height:0.2}
execute if score @s ap.powerup.ring matches 80.. run scoreboard players set @s ap.powerup.ring 0

data remove storage arenaproject:game_memory powerup_ring
