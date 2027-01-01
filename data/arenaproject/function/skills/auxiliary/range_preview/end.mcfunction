#########################################################################
## Chiamata da arenaproject:skills/auxiliary/range_preview/step        ##
## Esecutore: il giocatore | Posizione: fine gittata, o dentro il muro ##
## Punto arancione un passo prima, per non finire nel blocco           ##
#########################################################################

particle dust{color:[1.0,0.5,0.0],scale:1.2} ^ ^ ^-0.5 0 0 0 0 1 force @s
scoreboard players reset #preview ap.teamID
return fail
