##########################################################
## Chiamata da arenaproject:match/intro/tick (announce) ##
## Title vuoto, subtitle "Ecco i partecipanti!" a chi   ##
## è sullo stand (giocatori e spettatori)               ##
##########################################################

data modify storage arenaproject:stand intro.step set value 1

title @a[tag=in_game] times 5 50 10
title @a[tag=ap.spectator,gamemode=spectator] times 5 50 10
title @a[tag=in_game] subtitle {text:"Ecco i partecipanti!",color:"gold"}
title @a[tag=ap.spectator,gamemode=spectator] subtitle {text:"Ecco i partecipanti!",color:"gold"}
title @a[tag=in_game] title ""
title @a[tag=ap.spectator,gamemode=spectator] title ""

execute as @a[tag=in_game] at @s run playsound block.note_block.bell voice @s ~ ~ ~ 1 0.7
execute as @a[tag=ap.spectator,gamemode=spectator] at @s run playsound block.note_block.bell voice @s ~ ~ ~ 1 0.7
