###########################################################
## Chiamata da arenaproject:match/round/new              ##
## Esecutore: un giocatore della squadra che ha perso    ##
## il round (round.loser)                                ##
## Vita massima vanilla = vite rimaste (ap.player.hearts ##
## da arenaproject:match/round/check_life)               ##
###########################################################

execute store result storage arenaproject:game_memory lives.value int 1 run scoreboard players get @s ap.player.hearts
function arenaproject:match/round/set_lives_apply with storage arenaproject:game_memory lives
data remove storage arenaproject:game_memory lives
