#############################################################################
## Chiamata da arenaproject:effects/disarm/sword/launch                    ##
## Esecutore e posizione: il giocatore disarmato                           ##
## Lascia un marker (disarm.spot) dove la spada si pianta: tre tentativi a ##
## caso nella zona intorno a lui, poi sotto i suoi piedi. Se sotto c'è il  ##
## vuoto resta all'altezza dei piedi                                       ##
#############################################################################

execute if function arenaproject:effects/disarm/sword/probe run return 1
execute if function arenaproject:effects/disarm/sword/probe run return 1
execute if function arenaproject:effects/disarm/sword/probe run return 1

scoreboard players set @s ap.temp 0
execute store success score @s ap.temp2 run function arenaproject:effects/disarm/sword/ground {max:80}
execute if score @s ap.temp2 matches 1 run return 1
summon marker ~ ~ ~ {Tags:["disarm.spot"]}
