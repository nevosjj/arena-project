#######################################################################
## Chiamata da arenaproject:skills/list/ultimate/phoenix_egg/rebirth ##
## Macro: arenaproject:game_memory recap (ID)                        ##
## Rinato: il colpo mortale di prima non è più quello che lo ha      ##
## ucciso. I danni del round restano                                 ##
#######################################################################

$data remove storage arenaproject:game_memory players[{ID:$(ID)}].recap.killer
