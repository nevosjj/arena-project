###################################################################
## Chiamata da arenaproject:skills/list/utility/slime_punch/tick ##
## Esecutore e posizione: il giocatore con il pugno carico       ##
## Tre gocce di slime che gli saltellano intorno, una dopo       ##
## l'altra (salto di 10 tick, giro completo in 30), e qualche    ##
## pezzetto di slime addosso. Nessun suono                       ##
###################################################################

function arenaproject:skills/list/utility/slime_punch/visual_drop {turn:0,phase:0}
function arenaproject:skills/list/utility/slime_punch/visual_drop {turn:120,phase:3}
function arenaproject:skills/list/utility/slime_punch/visual_drop {turn:240,phase:7}
particle item_slime ~ ~1.1 ~ 0.35 0.6 0.35 0 1 force
