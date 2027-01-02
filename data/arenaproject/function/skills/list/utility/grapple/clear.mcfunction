###################################################################
## Chiamata da arenaproject:match/clean/skill_state              ##
## Esecutore: un giocatore in partita                            ##
## Gancio e corda li tolgono match/round/new e match/end/cleanup ##
###################################################################

function arenaproject:skills/list/utility/grapple/flight/stop
function arenaproject:skills/auxiliary/impulse/done
tag @s remove grapple.owner
tag @s remove grapple.holder
scoreboard players reset @s ap.grapple.hold
