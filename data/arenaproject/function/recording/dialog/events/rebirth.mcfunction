################################################################
## Chiamata da arenaproject:recording/dialog/pages/round_loop ##
## "X è rinato dall'Uovo di fenice"                           ##
################################################################

data modify storage arenaproject:recording_view icon set value "minecraft:gunpowder"
data modify storage arenaproject:recording_view line append value {text:"",color:"aqua"}
data modify storage arenaproject:recording_view line[-1].text set from storage arenaproject:recording_view loop.entry.player
data modify storage arenaproject:recording_view line append value {text:" è rinato dall'",color:"gray"}
data modify storage arenaproject:recording_view line append value {text:"Uovo di fenice",color:"gold"}
