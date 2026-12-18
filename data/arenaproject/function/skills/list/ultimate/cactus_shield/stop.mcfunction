#################################################################
## Chiamata da cactus_shield/burst || cactus_shield/wither     ##
## Esecutore: il caster                                        ##
## Unica fine dello stato sul giocatore. La suprema si usa una ##
## volta per round: torna il vetro delle altre supreme usate   ##
#################################################################

tag @s remove cactus_shield.active
tag @s remove cactus_shield.ready
tag @s remove cactus_shield.armed
scoreboard players reset @s ap.cactus.time
scoreboard players reset @s ap.cactus.spines
scoreboard players reset @s ap.cactus.pulse
scoreboard players reset @s ap.cactus.hold

function arenaproject:skills/activations/flow/unavailable {hotbarIndex:3,skillTYPE_txt:"ultimate",glassItem:"red_stained_glass_pane",glassName:"IN RICARICA",glassColor:"red"}
function arenaproject:health/auxiliary/actionbar
