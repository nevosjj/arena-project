######################################################################
## Chiamata da arenaproject:skills/activations/trigger/general/tree ##
## Esecutore e posizione: il caster                                 ##
## Macro: temporary.condition (skillTYPE_txt, ID)                   ##
## Tagga il caster ed evoca il marker che farà il raycast.          ##
######################################################################

# Tag di target
$tag @s add $(skillTYPE_txt).condition.user_$(ID)
tag @s add condition.rotation.target

# Marker di controllo
$summon marker ~ ~ ~ {Tags:["$(skillTYPE_txt).marker.check","new_condition_marker"]}

# Partenza del raycast
execute as @e[type=marker,limit=1,sort=nearest,tag=new_condition_marker] at @s run function arenaproject:skills/activations/trigger/raycast/init
