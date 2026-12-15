###########################################################
## Chiamata da arenaproject:match/fireworks/launch       ##
## Esecutore: il marker fireworks.point                  ##
## Macro: distance (8-16), under (quota massima), life,  ##
## color (rosso, verde o giallo, da launch)              ##
## Il marker avanza di distance blocchi nella sua        ##
## direzione, scende sul primo pavimento libero sotto    ##
## under (così non finisce sui tetti) e lancia il fuoco  ##
###########################################################

# Avanti di distance blocchi
$execute at @s run tp @s ^ ^ ^$(distance)

# Primo blocco con 2 blocchi d'aria sopra, partendo da under verso il basso.
# Se la colonna non ha pavimento (fuori mappa) fallisce e il marker resta dov'è
$execute at @s run spreadplayers ~ ~ 0 1 under $(under) false @s

# Fuoco d'artificio
$execute at @s run summon firework_rocket ~ ~ ~ {LifeTime:$(life),FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{flight_duration:1,explosions:[{shape:"small_ball",colors:[I;$(color)],fade_colors:[I;16777215],has_trail:true}]}}}}
