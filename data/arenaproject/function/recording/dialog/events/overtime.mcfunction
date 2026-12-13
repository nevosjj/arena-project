################################################################
## Chiamata da arenaproject:recording/dialog/pages/round_loop ##
## "Inizia l'overtime"                                        ##
################################################################

data modify storage arenaproject:recording_view icon set value "minecraft:clock"
data modify storage arenaproject:recording_view line append value {text:"Inizia l'overtime",color:"dark_red"}
