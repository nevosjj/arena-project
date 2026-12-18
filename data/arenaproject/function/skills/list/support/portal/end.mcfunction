#########################################################
## Chiamata da portal/tick || portal/press ||          ##
## arenaproject:skills/list/ultimate/phoenix_egg/reset ##
## Esecutore: il caster                                ##
## Unica fine del portale: usato, scaduto, morte,      ##
## round finito o rinascita. Parte la ricarica         ##
#########################################################

tag @s remove portal.active
tag @s remove portal.armed
scoreboard players reset @s ap.portal.hold
scoreboard players reset @s ap.duration.support

# Portale
execute store result storage arenaproject:game_memory portal_end.ID int 1 run scoreboard players get @s ap.ID
function arenaproject:skills/list/support/portal/close with storage arenaproject:game_memory portal_end
data remove storage arenaproject:game_memory portal_end

# Ricarica (vetro al posto dell'oggetto di riattivazione)
function arenaproject:skills/cooldowns/delayed/start {skillTYPE_txt:"support",hotbarIndex:2}
function arenaproject:health/auxiliary/actionbar
