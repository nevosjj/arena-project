############################################################
## Chiamata da arenaproject:tick/skills                   ##
## Esecutore e posizione: un giocatore stordito           ##
## Aureola, oggetti bloccati e durata; a 0, o alla morte, ##
## toglie l'effetto                                       ##
############################################################

execute if entity @s[tag=round.dead] run return run function arenaproject:effects/stun/end

# Aureola: 24° per tick, un giro ogni 15 tick
execute store result storage arenaproject:game_memory stun_halo.angle int 24 run scoreboard players get @s ap.effect.stunned
function arenaproject:effects/stun/halo with storage arenaproject:game_memory stun_halo
data remove storage arenaproject:game_memory stun_halo

# Oggetti (solo in combattimento, come slots/check)
execute if entity @s[tag=energy.activated] run function arenaproject:effects/stun/items

scoreboard players remove @s ap.effect.stunned 1
execute if score @s ap.effect.stunned matches ..0 run function arenaproject:effects/stun/end
execute unless score @s ap.effect.stunned matches 0.. run function arenaproject:health/auxiliary/actionbar
