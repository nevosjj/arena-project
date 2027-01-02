####################################################################
## Chiamata da portal/press || magnetic_impulse/teleport ||       ##
## arenaproject:skills/list/ultimate/phoenix_egg/reset            ##
## Esecutore: il caster con il Rampino in uso                     ##
## Portato altrove, o rinato: l'abilità finisce senza Stordimento ##
####################################################################

execute store result storage arenaproject:game_memory grapple_cancel.ID int 1 run scoreboard players get @s ap.ID
function arenaproject:skills/list/utility/grapple/cancel_hook with storage arenaproject:game_memory grapple_cancel
data remove storage arenaproject:game_memory grapple_cancel
