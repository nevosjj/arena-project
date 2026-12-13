#############################################################
## Chiamata da arenaproject:tick/skills                    ##
## Esecutore e posizione: un giocatore stordito da Scambio ##
## Scala il contatore e, a 0, rimuove lo stordimento.      ##
#############################################################

execute unless score @s ap.switch.counter matches ..0 run return run scoreboard players remove @s ap.switch.counter 1

scoreboard players reset @s ap.switch.counter
attribute @s minecraft:movement_speed modifier remove arenaproject:switch/stun
attribute @s minecraft:jump_strength modifier remove arenaproject:switch/stun
tag @s remove switch.stunned
