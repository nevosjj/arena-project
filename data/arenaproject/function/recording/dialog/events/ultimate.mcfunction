################################################################
## Chiamata da arenaproject:recording/dialog/pages/round_loop ##
## "X ha attivato la ultimate Y", con l'oggetto di Y. Le      ##
## partite più vecchie non ce l'hanno: resta la carta         ##
################################################################

data modify storage arenaproject:recording_view icon set from storage arenaproject:recording_view loop.entry.item
data modify storage arenaproject:recording_view line append value {text:"",color:"aqua"}
data modify storage arenaproject:recording_view line[-1].text set from storage arenaproject:recording_view loop.entry.player
data modify storage arenaproject:recording_view line append value {text:" ha attivato la ultimate ",color:"gray"}
data modify storage arenaproject:recording_view line append value {text:"",color:"gold"}
data modify storage arenaproject:recording_view line[-1].text set from storage arenaproject:recording_view loop.entry.skill
