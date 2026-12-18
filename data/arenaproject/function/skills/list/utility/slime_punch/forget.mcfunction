##################################################################
## Chiamata da arenaproject:skills/list/utility/slime_punch/end ##
## Macro: arenaproject:game_memory slime_end (ID)               ##
##################################################################

$execute as @e[type=marker,tag=slime_punch.marker,tag=!slime_punch.flight,tag=!slime_punch.this,scores={ap.ID=$(ID)}] run function arenaproject:skills/list/utility/slime_punch/kill
