##########################################################
## Chiamata da arenaproject:tick/skills                 ##
## Esecutore e posizione: un giocatore rallentato       ##
## Scala la durata; a 0, o alla morte, toglie l'effetto ##
##########################################################

execute if entity @s[tag=round.dead] run return run function arenaproject:effects/slow/end

# Azzurro. Modello comune delle particelle degli effetti: cambia solo il colore (lo Stordimento ha la sua corona)
particle entity_effect{color:[0.412,0.843,1.000,0.40]} ~ ~1 ~ 0.05 0.5 0.05 0.05 1 force

scoreboard players remove @s ap.effect.slowed 1
execute if score @s ap.effect.slowed matches 1.. run return 0
function arenaproject:effects/slow/end
function arenaproject:health/auxiliary/actionbar
