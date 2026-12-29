###########################################################################
## Chiamata da arenaproject:skills/list/support/stellar_favor/setup,     ##
## poi da sé stessa                                                      ##
## Esecutore e posizione: il caster | ap.temp: stelle ancora da evocare  ##
## Storage: arenaproject:game_memory stellar_ring (ID, i, count, step e  ##
## misure della linea). i: numero della stella, da 0                     ##
## Una stella ogni 360 / count gradi, ognuna con la linea verso quella   ##
## step posti più avanti: insieme disegnano una stella con count punte.  ##
## step = 2 * count / 5 (minimo 1): così, con qualsiasi numero, le linee ##
## non passano più vicine al corpo che con 5 stelle                      ##
###########################################################################

execute unless score @s ap.temp matches 1.. run return 0

data modify storage arenaproject:game_memory stellar_ring.yaw set compute default float arenaproject:skills/stellar_favor/yaw
function arenaproject:skills/list/support/stellar_favor/star/summon with storage arenaproject:game_memory stellar_ring

# Linea (con una stella sola non c'è niente da unire)
data modify storage arenaproject:game_memory stellar_ring.line set compute default float arenaproject:skills/stellar_favor/line_yaw
data modify storage arenaproject:game_memory stellar_ring.end set compute default integer arenaproject:skills/stellar_favor/line_end
execute unless data storage arenaproject:game_memory stellar_ring{count:1} run function arenaproject:skills/list/support/stellar_favor/star/line with storage arenaproject:game_memory stellar_ring

execute store result storage arenaproject:game_memory stellar_ring.i int 1 run compute default integer {type:"minecraft:add",inputs:[{type:"minecraft:storage",storage:"arenaproject:game_memory",path:"stellar_ring.i",fallback:0},1]}
scoreboard players remove @s ap.temp 1
function arenaproject:skills/list/support/stellar_favor/star/ring
