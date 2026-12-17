##################################################################
## Chiamata da                                                  ##
## arenaproject:match/round/pause                               ##
## arenaproject:match/end/win                                   ##
## arenaproject:admin/main/cancel_match                         ##
## arenaproject:admin/main/no_powerups                          ##
## Ferma il ciclo (stopwatch arenaproject:powerup/*): anteprima ##
## e potenziamento in campo spariscono, i berserk attivi        ##
## finiscono.                                                   ##
##################################################################

# Stopwatch del ciclo
stopwatch remove arenaproject:powerup/cycle
stopwatch remove arenaproject:powerup/incoming
stopwatch remove arenaproject:powerup/life

# Entità
kill @e[type=marker,tag=powerup.brain]
kill @e[type=block_display,tag=powerup.visual]
kill @e[type=block_display,tag=powerup.zone]

# Berserk attivi (i marker degli anelli muoiono da soli)
execute as @a[tag=powerup.berserk] run function arenaproject:powerup/types/berserk/end

# Sidebar
function arenaproject:powerup/display/none
