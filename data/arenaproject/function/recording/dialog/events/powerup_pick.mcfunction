################################################################
## Chiamata da arenaproject:recording/dialog/pages/round_loop ##
## "X ha raccolto il power-up Y"                              ##
################################################################

data modify storage arenaproject:recording_view icon set value "minecraft:golden_pickaxe"
data modify storage arenaproject:recording_view line append value {text:"",color:"aqua"}
data modify storage arenaproject:recording_view line[-1].text set from storage arenaproject:recording_view loop.entry.player
data modify storage arenaproject:recording_view line append value {text:" ha raccolto il power-up ",color:"gray"}
function arenaproject:recording/dialog/events/powerup_name
