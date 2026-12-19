##################################################################
## Chiamata da                                                  ##
## arenaproject:match/round/pause                               ##
## arenaproject:match/end/win                                   ##
## arenaproject:admin/main/cancel_match                         ##
## arenaproject:admin/main/no_powerups                          ##
## Ferma il ciclo (stopwatch arenaproject:powerup/*): anteprima ##
## e pozione in campo spariscono, gli effetti delle pozioni     ##
## (Furia, Ghiaccio) finiscono.                                 ##
##################################################################

# Stopwatch del ciclo
stopwatch remove arenaproject:powerup/cycle
stopwatch remove arenaproject:powerup/incoming
stopwatch remove arenaproject:powerup/life

# Entità
kill @e[type=marker,tag=powerup.brain]
kill @e[type=block_display,tag=powerup.visual]
kill @e[type=block_display,tag=powerup.zone]

# Pozioni attive, con le loro fasce
kill @e[type=marker,tag=powerup.band]
execute as @a[tag=powerup.berserk] run function arenaproject:powerup/types/berserk/end
execute as @a[tag=powerup.ice] run function arenaproject:powerup/types/ice/end

# Sidebar
function arenaproject:powerup/display/none
