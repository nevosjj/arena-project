#################################################################
## Chiamata da arenaproject:skills/list/offensive/tornado/tick ##
## Esecutore e posizione: il marker | Macro: i suoi data       ##
## Colpo: danno ai nemici nel raggio, suono e cerchio rosso    ##
## chiaro del raggio alla base (solo in questo tick)           ##
#################################################################

# Ricerca danno
function arenaproject:skills/auxiliary/targeting/search_damage with entity @s data

# Feedback sonoro
playsound entity.breeze.land hostile @a ~ ~ ~ 0.5 0.8 0.1

# Cerchio del raggio (marker temporaneo, si uccide da solo in ability_range)
summon marker ~ ~0.1 ~ {Tags:["tornado.range"],data:{particles:"dust{color:[1.0,0.45,0.45],scale:1.5}"}}
data modify entity @e[type=marker,distance=..1,limit=1,sort=nearest,tag=tornado.range] data.distance set from entity @s data.range
execute as @e[type=marker,distance=..1,limit=1,sort=nearest,tag=tornado.range] at @s run function arenaproject:skills/auxiliary/ability_range with entity @s data

# Prossimo colpo
$scoreboard players set @s ap.counter.offensive $(interval)
