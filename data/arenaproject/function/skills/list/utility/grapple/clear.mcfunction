###################################################################
## Chiamata da arenaproject:match/clean/skill_state              ##
## Esecutore: un giocatore in partita                            ##
## Gancio e corda li tolgono match/round/new e match/end/cleanup ##
###################################################################

function arenaproject:skills/list/utility/grapple/launch/stop
function arenaproject:skills/list/utility/grapple/reward/end
function arenaproject:skills/auxiliary/impulse/done
tag @s remove grapple.active
tag @s remove grapple.armed
tag @s remove grapple.owner
tag @s remove grapple.holder
scoreboard players reset @s ap.grapple.hold
scoreboard players reset @s ap.grapple.presses
