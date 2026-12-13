####################################################################
## Chiamata da arenaproject:skills/list/utility/end_teleport/init ##
## Esecutore e posizione: il marker "shadow.recursion"            ##
## Raycast fino al muro o alla gittata, poi teletrasporto.        ##
####################################################################

# Raycast
function arenaproject:skills/auxiliary/raycast/start {step:"arenaproject:skills/list/utility/end_teleport/step"}

# Arrivo (nella posizione finale del marker)
execute at @s run function arenaproject:skills/list/utility/end_teleport/end
