###########################################################
## Chiamata da arenaproject:tick/skills                  ##
## Esecutore e posizione: un giocatore stordito          ##
## Corona, oggetti bloccati e durata; a 0, o alla morte, ##
## toglie l'effetto                                      ##
###########################################################

execute if entity @s[tag=round.dead] run return run function arenaproject:effects/stun/end

# Corona: una particella ogni 3 tick (provider arenaproject:effects/stun/phase), un giro ogni 15 tick
execute store result score @s ap.temp run compute entity @s integer arenaproject:effects/stun/phase
execute if score @s ap.temp matches 0 store result storage arenaproject:game_memory stun_halo.angle int 24 run scoreboard players get @s ap.effect.stunned
execute if score @s ap.temp matches 0 run function arenaproject:effects/stun/halo with storage arenaproject:game_memory stun_halo
execute if score @s ap.temp matches 0 run data remove storage arenaproject:game_memory stun_halo
scoreboard players reset @s ap.temp

# Oggetti (solo in combattimento, come slots/check)
execute if entity @s[tag=energy.activated] run function arenaproject:effects/stun/items

scoreboard players remove @s ap.effect.stunned 1
execute if score @s ap.effect.stunned matches ..0 run function arenaproject:effects/stun/end
execute unless score @s ap.effect.stunned matches 0.. run function arenaproject:health/auxiliary/actionbar
