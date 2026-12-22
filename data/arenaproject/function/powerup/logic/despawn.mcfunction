######################################################################################
## Chiamata da arenaproject:tick/match_stopwatches (arenaproject:powerup/life a 5s) ##
## Nessuno l'ha raccolto: sparisce e riparte l'attesa (non in                       ##
## overtime).                                                                       ##
######################################################################################

stopwatch remove arenaproject:powerup/life

# Feedback
execute at @e[type=marker,tag=powerup.active,limit=1] run particle poof ~ ~0.8 ~ 0.2 0.2 0.2 0.02 15 force
execute at @e[type=marker,tag=powerup.active,limit=1] run playsound block.beacon.deactivate master @a ~ ~ ~ 1.5 1.5
execute at @e[type=marker,tag=powerup.active,limit=1] run playsound block.glass.break master @a ~ ~ ~ 1.5 0.75

# Rimozione
kill @e[type=block_display,tag=powerup.visual]
kill @e[type=marker,tag=powerup.active]

# Ciclo (non in overtime, né con le pozioni tolte da un admin: admin/main/powerup_now ne evoca una lo stesso)
execute unless score #overtime ap.bool matches 1 unless data storage arenaproject:game_memory adminOff{powerups:1b} run stopwatch create arenaproject:powerup/cycle

# Sidebar
function arenaproject:powerup/display/none
