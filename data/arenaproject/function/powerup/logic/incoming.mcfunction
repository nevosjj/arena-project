########################################################
## Chiamata da arenaproject:powerup/logic/announce    ##
## Macro: arenaproject:game_memory temporary.powerup  ##
##        (pos, type, glowColor, size, dust, dustTo)  ##
## Evoca il marker del potenziamento in anteprima. Il ##
## marker fa da cervello fino alla raccolta.          ##
## Evoca anche la zona (quadrato di lato size,        ##
## visibile oltre i muri), che resta fino alla        ##
## comparsa.                                          ##
########################################################

# Cervello (contatori di melodia, conto alla rovescia e cerchi)
$summon marker $(pos) {Tags:["powerup.brain","powerup.incoming"],data:{type:"$(type)",dust:"$(dust)",dustTo:"$(dustTo)"}}
scoreboard players set @e[type=marker,tag=powerup.incoming] ap.powerup.melody 0
scoreboard players set @e[type=marker,tag=powerup.incoming] ap.powerup.countdown 0
scoreboard players set @e[type=marker,tag=powerup.incoming] ap.powerup.ring 0
scoreboard players set @e[type=marker,tag=powerup.incoming] ap.temp2 0

# Zona: lastra sottile con contorno luminoso del colore del tipo
kill @e[type=block_display,tag=powerup.zone]
$summon block_display $(pos) {Tags:["powerup.zone","powerup.zone_new"],block_state:{id:"minecraft:light_gray_stained_glass"},Glowing:1b,glow_color_override:$(glowColor),brightness:{sky:15,block:15},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0.01f,0f],scale:[1f,0.05f,1f]}}

# Dimensioni: lato = size, centrato sul punto (traslazione = -size / 2)
execute store result entity @e[type=block_display,tag=powerup.zone_new,limit=1] transformation.scale[0] float 1 run data get storage arenaproject:game_memory temporary.powerup.size
execute store result entity @e[type=block_display,tag=powerup.zone_new,limit=1] transformation.scale[2] float 1 run data get storage arenaproject:game_memory temporary.powerup.size
execute store result entity @e[type=block_display,tag=powerup.zone_new,limit=1] transformation.translation[0] float -0.5 run data get storage arenaproject:game_memory temporary.powerup.size
execute store result entity @e[type=block_display,tag=powerup.zone_new,limit=1] transformation.translation[2] float -0.5 run data get storage arenaproject:game_memory temporary.powerup.size
tag @e[type=block_display,tag=powerup.zone_new] remove powerup.zone_new
