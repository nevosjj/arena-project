#####################################################################
## Chiamata da arenaproject:effects/disarm/back || tick (morte) || ##
## arenaproject:skills/auxiliary/remove_debuff                     ##
## Esecutore: il giocatore                                         ##
## Toglie l'effetto e rimette la spada                             ##
## Non aggiorna l'actionbar                                        ##
#####################################################################

function arenaproject:effects/disarm/clear

# Solo in combattimento. Da stordito la rimette arenaproject:effects/stun/end
execute unless entity @s[tag=energy.activated] run return 0
execute if score @s ap.effect.stunned matches 0.. run return 0
function arenaproject:skills/auxiliary/slots/fix {slot:0,type:"offensive"}
