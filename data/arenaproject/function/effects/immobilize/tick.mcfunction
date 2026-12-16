##########################################################
## Chiamata da arenaproject:tick/skills                 ##
## Esecutore e posizione: un giocatore immobilizzato    ##
## Scala la durata; a 0, o alla morte, toglie l'effetto ##
##########################################################

execute if entity @s[tag=round.dead] run return run function arenaproject:effects/immobilize/end

particle instant_effect{color:[0.722,0.482,0.122]} ~ ~1 ~ 0.05 0.5 0.05 0.05 1 force

scoreboard players remove @s ap.effect.immobilized 1
execute if score @s ap.effect.immobilized matches ..0 run function arenaproject:effects/immobilize/end
execute unless score @s ap.effect.immobilized matches 0.. run function arenaproject:health/auxiliary/actionbar
