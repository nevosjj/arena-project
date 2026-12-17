#################################################################
## Chiamata da arenaproject:skills/list/offensive/tornado/tick ##
## Esecutore e posizione: il proiettile (item, tag projectile) ##
## Macro: offset (deviazione massima, in gradi)                ##
## Il tornado che lo chiama ha il tag tornado.current.         ##
## Solo proiettili nemici: li rimanda nella direzione opposta  ##
## al loro moto, con una deviazione casuale, alla loro         ##
## velocità di lancio (data.motion). Una volta sola per        ##
## proiettile                                                  ##
#################################################################

# Solo nemici (la squadra del proiettile è nei suoi data)
execute store result score @s ap.teamID run data get entity @s data.teamID
execute if score @s ap.teamID = @e[type=marker,tag=tornado.current,limit=1] ap.teamID run return fail
tag @s add tornado.deflected

# Direzione opposta (in millesimi: conta solo la direzione) e deviazione
execute store result storage arenaproject:game_memory tornado.dx int -1 run data get entity @s Motion[0] 1000
execute store result storage arenaproject:game_memory tornado.dy int -1 run data get entity @s Motion[1] 1000
execute store result storage arenaproject:game_memory tornado.dz int -1 run data get entity @s Motion[2] 1000
$execute store result storage arenaproject:game_memory tornado.offset int 1 run random value -$(offset)..$(offset)
data modify storage arenaproject:game_memory tornado.motion set from entity @s data.motion

# Applicazione
function arenaproject:skills/list/offensive/tornado/deflect_apply with storage arenaproject:game_memory tornado
data remove storage arenaproject:game_memory tornado

# Feedback
particle small_gust ~ ~ ~ 0 0 0 0 1 force
playsound entity.breeze.deflect hostile @a ~ ~ ~ 0.6 1.2
