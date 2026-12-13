############################################################################################
## Chiamata da arenaproject:root/ticks/stopwatches (arenaproject:match/powerup/life a 5s) ##
## Nessuno l'ha raccolto: sparisce e riparte l'attesa (non in                             ##
## overtime).                                                                             ##
############################################################################################

stopwatch remove arenaproject:match/powerup/life

# Feedback
execute at @e[type=marker,tag=powerup.active,limit=1] run particle poof ~ ~0.8 ~ 0.2 0.2 0.2 0.02 15 force
execute at @e[type=marker,tag=powerup.active,limit=1] run playsound block.beacon.deactivate master @a ~ ~ ~ 1.5 1.5
execute at @e[type=marker,tag=powerup.active,limit=1] run playsound block.glass.break master @a ~ ~ ~ 1.5 0.75

# Rimozione
kill @e[type=block_display,tag=powerup.visual]
kill @e[type=marker,tag=powerup.active]

# Ciclo (non in overtime)
execute unless score #overtime ap.bool matches 1 run stopwatch create arenaproject:match/powerup/cycle

# Sidebar
function arenaproject:match/display/powerup/none
