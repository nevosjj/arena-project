########################################################################
## Chiamata da                                                        ##
## arenaproject:match/events/round_pause                              ##
## arenaproject:match/end/win                                         ##
## arenaproject:admin/main/cancel_match                               ##
## Ferma il ciclo (stopwatch arenaproject:match/powerup/*): anteprima ##
## e potenziamento in campo spariscono, i berserk attivi              ##
## finiscono.                                                         ##
########################################################################

# Stopwatch del ciclo
stopwatch remove arenaproject:match/powerup/cycle
stopwatch remove arenaproject:match/powerup/incoming
stopwatch remove arenaproject:match/powerup/life

# Entità
kill @e[type=marker,tag=powerup.brain]
kill @e[type=block_display,tag=powerup.visual]
kill @e[type=block_display,tag=powerup.zone]

# Berserk attivi (i marker degli anelli muoiono da soli)
execute as @a[tag=powerup.berserk] run function arenaproject:match/events/powerup/types/berserk/end

# Sidebar
function arenaproject:match/display/powerup/none
