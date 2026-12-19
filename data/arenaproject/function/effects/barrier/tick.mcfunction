##########################################################
## Chiamata da arenaproject:tick/skills                 ##
## Esecutore e posizione: un giocatore con la barriera  ##
## Scala la durata; a 0, o alla morte, toglie l'effetto ##
##########################################################

execute if entity @s[tag=round.dead] run return run function arenaproject:effects/barrier/end

# Giallo pastello (stesso modello di arenaproject:effects/slow/tick)
particle entity_effect{color:[1.000,0.933,0.600,0.40]} ~ ~1 ~ 0.05 0.5 0.05 0.05 1 force

scoreboard players remove @s ap.effect.barrier 1
execute if score @s ap.effect.barrier matches 1.. run return 0

# Scaduta
function arenaproject:effects/barrier/end
function arenaproject:health/auxiliary/actionbar

