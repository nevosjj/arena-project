##########################################################
## Chiamata da arenaproject:match/fireworks/burst       ##
## Esecutore: il marker fireworks.point                 ##
## Macro: distance (6-9), height (2-7), color           ##
## Il marker avanza nella sua direzione, sale e fa      ##
## esplodere subito il fuoco (LifeTime 0)               ##
##########################################################

$execute at @s run tp @s ^ ^$(height) ^$(distance)
$execute at @s run summon firework_rocket ~ ~ ~ {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{flight_duration:1,explosions:[{shape:"large_ball",colors:[I;$(color)],fade_colors:[I;16777215],has_twinkle:true}]}}}}
