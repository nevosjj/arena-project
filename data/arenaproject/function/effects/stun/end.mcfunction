#############################################################
## Chiamata da arenaproject:effects/stun/tick ||           ##
## arenaproject:skills/auxiliary/remove_debuff             ##
## Esecutore: il giocatore                                 ##
## Toglie lo stordimento e rimette gli oggetti nello stato ##
## in cui sarebbero adesso (pronti, IN USO, IN RICARICA)   ##
#############################################################

function arenaproject:effects/stun/clear

# Oggetti dalle copie dell'ender chest (solo in combattimento)
execute unless entity @s[tag=energy.activated] run return 0
# Disarmato: niente spada, il segnaposto
execute unless score @s ap.effect.disarmed matches 0.. run function arenaproject:skills/auxiliary/slots/fix {slot:0,type:"offensive"}
execute if score @s ap.effect.disarmed matches 0.. run function arenaproject:effects/disarm/items
function arenaproject:skills/auxiliary/slots/fix {slot:1,type:"utility"}
function arenaproject:skills/auxiliary/slots/fix {slot:2,type:"support"}
function arenaproject:skills/auxiliary/slots/fix {slot:3,type:"ultimate"}
