################################################################
## Chiamata da arenaproject:recording/dialog/pages/round_loop ##
## "È comparso il power-up Y"                                 ##
################################################################

data modify storage arenaproject:recording_view icon set value "minecraft:gold_block"
data modify storage arenaproject:recording_view line append value {text:"È comparso il power-up ",color:"gray"}
function arenaproject:recording/dialog/events/powerup_name
