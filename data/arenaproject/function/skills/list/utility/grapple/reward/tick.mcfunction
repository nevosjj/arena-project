#########################################################
## Chiamata da arenaproject:tick/skills                ##
## Esecutore: un giocatore con la velocità del Rampino ##
#########################################################

scoreboard players remove @s ap.grapple.boost 1
execute if score @s ap.grapple.boost matches 1.. run return 0
function arenaproject:skills/list/utility/grapple/reward/end
function arenaproject:health/auxiliary/actionbar
