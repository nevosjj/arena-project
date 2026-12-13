##########################################################################
## Chiamata da                                                          ##
## arenaproject:match/events/powerup/types/berserk/tick (tempo scaduto) ##
## arenaproject:match/events/powerup/logic/clean (fine round o partita) ##
## arenaproject:health/deaths/health (morte)                            ##
## Esecutore: il giocatore con il berserk                               ##
##########################################################################

# Rimozione stato (fine del +bonus% danni)
tag @s remove powerup.berserk
scoreboard players reset @s ap.powerup.berserk_timer

# Feedback
execute at @s run playsound block.fire.extinguish player @s ~ ~ ~ 0.8 0.8
