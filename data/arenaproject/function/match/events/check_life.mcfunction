##############################################################
## Chiamata da arenaproject:health/deaths/health            ##
## La funzione cerca di capire se far continuare la partita ##
##############################################################

# Simula la perdita di una vita (un round, quindi 2 cuori vanilla)
scoreboard players remove @s ap.player.hearts 2

# Nel caso che la partita debba continuare, si inserisce lo score in uno storage per applicare la nuova vita
execute store result storage arenaproject:game_memory roundbreakTemp.newLives float 1.0 run scoreboard players get @s ap.player.hearts

# Caso in cui il giocatore ha ancora vita
execute if score @s ap.player.hearts matches 1.. run return run function arenaproject:match/events/round_pause

# Caso in cui il giocatore non ha più vita
execute if score @s ap.player.hearts matches ..0 run return run function arenaproject:match/end/win