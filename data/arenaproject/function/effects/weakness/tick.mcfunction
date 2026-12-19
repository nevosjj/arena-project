###################################################################
## Chiamata da arenaproject:tick/skills                          ##
## Esecutore e posizione: un giocatore indebolito                ##
## Scala le durate; quando scade una voce si ricalcola la somma. ##
## Alla morte toglie l'effetto                                   ##
###################################################################

execute if entity @s[tag=round.dead] run return run function arenaproject:effects/weakness/end

# Grigio cenere, dal torso
particle entity_effect{color:[0.350,0.320,0.300,1.00]} ~ ~1 ~ 0.2 0.25 0.2 0 1 force

scoreboard players remove @s ap.effect.weakened 1
scoreboard players remove @s ap.effect.weakness_next 1
execute if score @s ap.effect.weakness_next matches ..0 run function arenaproject:effects/weakness/refresh
