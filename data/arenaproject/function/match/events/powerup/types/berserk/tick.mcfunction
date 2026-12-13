##############################################
## Chiamata da arenaproject:root/ticks/main ##
## Esecutore: il giocatore con il berserk   ##
##############################################

scoreboard players remove @s ap.powerup.berserk_timer 1
execute if score @s ap.powerup.berserk_timer matches ..0 run function arenaproject:match/events/powerup/types/berserk/end
