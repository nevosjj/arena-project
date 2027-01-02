##############################################################
## Chiamata da arenaproject:skills/list/utility/grapple/end ##
## Esecutore: il caster                                     ##
##############################################################

function arenaproject:skills/list/utility/grapple/launch/stop
tag @s remove grapple.active
tag @s remove grapple.armed
scoreboard players reset @s ap.grapple.hold
scoreboard players reset @s ap.grapple.presses
scoreboard players reset @s ap.duration.utility
function arenaproject:skills/cooldowns/delayed/start {skillTYPE_txt:"utility",hotbarIndex:1}
function arenaproject:health/auxiliary/actionbar
