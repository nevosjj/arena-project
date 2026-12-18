#####################################################################
## Chiamata da arenaproject:skills/list/utility/slime_punch/attack ##
## Macro: arenaproject:game_memory slime_punch (ID)                ##
#####################################################################

$tag @e[type=marker,tag=slime_punch.marker,tag=!slime_punch.flight,scores={ap.ID=$(ID)},limit=1] add slime_punch.this
