##########################################################
## Chiamata da arenaproject:melody/tick                 ##
## Esecutore: un giocatore con l'avviso vita bassa      ##
## Fa partire la melodia una volta sola quando la vita  ##
## arriva alla soglia (ap.pref.low_at, in HP). Si       ##
## riarma quando la vita torna sopra                    ##
##########################################################

execute if score @s ap.stat.current_health > @s ap.pref.low_at run return run scoreboard players reset @s ap.melody.low_done
execute if score @s ap.melody.low_done matches 1 run return 0

# Morto, o round finito
execute if score @s ap.stat.current_health matches ..0 run return 0
execute if entity @s[tag=round.dead] run return 0
execute if data storage arenaproject:game_memory round{ended:1b} run return 0

# Interrompe le altre melodie
scoreboard players reset @s ap.melody.util
scoreboard players reset @s ap.melody.supp
scoreboard players reset @s ap.melody.ult
scoreboard players set @s ap.melody.low_done 1
scoreboard players set @s ap.melody.low 0
