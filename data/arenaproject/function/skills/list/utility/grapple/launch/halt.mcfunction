#################################################################
## Chiamata da grapple/launch/crash_end || grapple/drag/impact ##
## Esecutore: chi vola. Si ferma sul posto                     ##
#################################################################

data modify storage arenaproject:game_memory impulse set value {x:0.0d,y:0.0d,z:0.0d}
function arenaproject:skills/auxiliary/impulse/apply
