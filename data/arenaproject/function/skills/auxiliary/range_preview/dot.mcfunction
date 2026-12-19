##################################################################
## Chiamata da arenaproject:skills/auxiliary/range_preview/step ##
## Esecutore: il giocatore | Posizione: il punto del percorso   ##
## Non addosso al giocatore. Il colore segue il tick prima      ##
##################################################################

scoreboard players set @s ap.preview.dot 3
execute if entity @s[distance=..1.8] run return 0
execute if entity @s[tag=range_preview.locked] run return run particle dust{color:[0.2,1.0,0.2],scale:0.7} ~ ~ ~ 0 0 0 0 1 force @s
particle dust{color:[0.75,0.75,0.75],scale:0.5} ~ ~ ~ 0 0 0 0 1 force @s
