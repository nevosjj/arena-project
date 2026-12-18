###################################################################
## Chiamata da arenaproject:skills/list/ultimate/broodmother/fly ##
## Esecutore: l'evocazione                                       ##
## Fine del salto: il ragno (tag broodmother.this) si ferma,     ##
## niente più colpo, prossimo salto fra jumpInterval tick.       ##
## I figli appena lanciati prendono vita qui: da ora si possono  ##
## colpire (tag player_summon)                                   ##
###################################################################

# Ragno: fermo (senza attrito scivolerebbe) e non più proiettile
data modify entity @e[type=#arenaproject:skills/broodmother,tag=broodmother.this,limit=1] Motion set value [0.0d,0.0d,0.0d]
tag @e[type=#arenaproject:skills/broodmother,tag=broodmother.this] remove projectile
tag @e[type=#arenaproject:skills/broodmother,tag=broodmother.this] remove tornado.deflected

# Stato: a terra
tag @s remove broodmother.flying
tag @s remove broodmother.armed
scoreboard players reset @s ap.counter.ultimate2
execute store result score @s ap.counter.ultimate run data get entity @s data.jumpInterval

# Feedback sonoro
execute at @s run playsound entity.spider.step hostile @a ~ ~ ~ 1 0.8

# Figli: fine del lancio
execute if entity @s[tag=broodmother.launch] run function arenaproject:skills/list/ultimate/broodmother/alive
