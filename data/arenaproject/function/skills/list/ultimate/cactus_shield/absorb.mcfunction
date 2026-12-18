################################################################
## Chiamata da arenaproject:health/math/incoming_damage, dopo ##
## le difese e prima della barriera (danno puro escluso)      ##
## Esecutore: il caster colpito                               ##
## Una parte del colpo (absorb %) diventa spine, il resto     ##
## prosegue. Oltre il limite delle spine il danno si riduce   ##
## lo stesso                                                  ##
################################################################

execute store result score @s ap.temp run compute entity @s integer arenaproject:skills/cactus_shield/absorbed
scoreboard players operation @s ap.incoming_damage -= @s ap.temp
scoreboard players operation @s ap.cactus.spines += @s ap.temp
scoreboard players operation @s ap.poststat.damage_halved += @s ap.temp
scoreboard players reset @s ap.temp

execute at @s run playsound enchant.thorns.hit player @a ~ ~ ~ 1 1.4
execute at @s run particle block{block_state:"minecraft:cactus"} ~ ~1 ~ 0.3 0.4 0.3 0 8 force
function arenaproject:skills/list/ultimate/cactus_shield/stretch
