#################################################################
## Chiamata da arenaproject:skills/list/offensive/tornado/init ##
## Esecutore: il marker | Posizione: i piedi del caster        ##
## Rotazione: quella del caster, senza pitch                   ##
## Punteggi del marker:                                        ##
## ap.duration.offensive -> tick di vita rimasti               ##
## ap.counter.offensive  -> tick al prossimo colpo             ##
## ap.temp               -> tick al prossimo suono             ##
## ap.temp2              -> angolo della grafica (0-359)       ##
#################################################################

# Durata e primo colpo (dopo un intervallo, non subito)
execute store result score @s ap.duration.offensive run data get entity @s data.duration
execute store result score @s ap.counter.offensive run data get entity @s data.interval
scoreboard players set @s ap.temp 10
scoreboard players set @s ap.temp2 0

# Posizione e direzione (la rotazione del marker è la direzione di marcia)
tp @s ~ ~ ~ ~ 0
tag @s add tornado.ready

# Feedback audio
playsound entity.guardian.hurt hostile @a ~ ~ ~ 2 0

# Partenza leggermente davanti al caster (stesse regole del movimento: muri e gradini)
execute at @s run function arenaproject:skills/list/offensive/tornado/move {speed:0.8}
