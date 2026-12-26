##################################################################
## Chiamata da arenaproject:tick/skills                         ##
## Esecutore e posizione: un giocatore stordito                 ##
## Oggetti bloccati e durata; a 0, o alla morte, toglie         ##
## l'effetto. Le paperelle si muovono da sole (stun/ducks/tick) ##
##################################################################

execute if entity @s[tag=round.dead] run return run function arenaproject:effects/stun/end

# Oggetti (solo in combattimento, come slots/check)
execute if entity @s[tag=energy.activated] run function arenaproject:effects/stun/items

scoreboard players remove @s ap.effect.stunned 1
execute if score @s ap.effect.stunned matches ..0 run function arenaproject:effects/stun/end
execute unless score @s ap.effect.stunned matches 0.. run function arenaproject:health/auxiliary/actionbar
