##########################################################
## Chiamata da arenaproject:tick/skills                 ##
## Esecutore e posizione: un giocatore ustionato        ##
## Scala la durata; a 0, o alla morte, toglie l'effetto ##
##########################################################

execute if entity @s[tag=round.dead] run return run function arenaproject:skills/list/offensive/burning_breath/burn/end

# Fiammelle che escono dal centro del corpo
particle flame ~ ~1 ~ 0.05 0.2 0.05 0.03 1 force

scoreboard players remove @s ap.burning_breath.time 1
execute if score @s ap.burning_breath.time matches 1.. run return 0
function arenaproject:skills/list/offensive/burning_breath/burn/end
function arenaproject:health/auxiliary/actionbar
