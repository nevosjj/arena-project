#############################################################
## Chiamata da                                             ##
## arenaproject:powerup/types/ice/tick (tempo scaduto)     ##
## arenaproject:powerup/logic/clean (fine round o partita) ##
## arenaproject:health/deaths/health (morte)               ##
## arenaproject:skills/list/ultimate/phoenix_egg/reset     ##
## Esecutore: il giocatore con il Ghiaccio                 ##
#############################################################

tag @s remove powerup.ice
scoreboard players reset @s ap.powerup.ice_timer

# Feedback
execute at @s run playsound block.powder_snow.break player @s ~ ~ ~ 1 0.8
