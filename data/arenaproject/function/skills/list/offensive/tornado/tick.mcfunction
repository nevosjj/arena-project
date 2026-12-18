#####################################################################
## Chiamata da arenaproject:tick/skills                            ##
## Esecutore e posizione: il marker | Macro: i suoi data           ##
## Ogni tick: grafica, suono ogni 10 tick, danno a intervalli,     ##
## proiettili respinti e avanzamento (fermo se ha toccato un muro) ##
#####################################################################

## Caso base
execute if score @s ap.duration.offensive matches ..0 run return run function arenaproject:skills/list/offensive/tornado/end

# Aggiornamento punteggi
scoreboard players remove @s ap.duration.offensive 1
scoreboard players remove @s ap.counter.offensive 1
scoreboard players remove @s ap.temp 1

# Grafica: angolo che gira di 24° a tick (avanti per metà anelli, indietro per gli altri)
scoreboard players add @s ap.temp2 24
execute if score @s ap.temp2 matches 360.. run scoreboard players remove @s ap.temp2 360
execute store result entity @s data.spin int 1 run scoreboard players get @s ap.temp2
execute store result entity @s data.spinBack int -1 run scoreboard players get @s ap.temp2
function arenaproject:skills/list/offensive/tornado/visual with entity @s data

# Suono
execute if score @s ap.temp matches ..0 run function arenaproject:skills/list/offensive/tornado/sound

# Danno (con il cerchio del raggio)
execute if score @s ap.counter.offensive matches ..0 run function arenaproject:skills/list/offensive/tornado/damage with entity @s data

# Proiettili nemici (item e Ragno madre in volo) nel raggio: respinti una volta sola
tag @s add tornado.current
$execute as @e[tag=projectile,tag=!tornado.deflected,distance=..$(range)] at @s run function arenaproject:skills/list/offensive/tornado/deflect {offset:$(deflectOffset)}
tag @s remove tornado.current

# Avanzamento (per ultimo: il resto del tick usa ancora la posizione di partenza)
execute unless entity @s[tag=tornado.stopped] run function arenaproject:skills/list/offensive/tornado/move with entity @s data
