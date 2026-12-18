#############################################################
## Chiamata da arenaproject:skills/auxiliary/charging/next ##
## Esecutore e posizione: il giocatore che carica          ##
## Nessun'altra carica possibile: clack, una volta sola    ##
#############################################################

tag @s add charging.full
playsound block.dispenser.dispense player @a ~ ~ ~ 2 1.6
