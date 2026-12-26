################################################################
## Chiamata da arenaproject:recording/dialog/pages/recap_rows ##
## Macro: una cura (who, what, damage, percent, color)        ##
################################################################

$data modify storage arenaproject:recording_view line append value {text:"\n",extra:[{text:""},{text:" "},{text:"$(what)",color:"$(color)"},{text:" di $(who)",color:"gray"},{text:": ",color:"gray"},{text:"$(damage)",color:"green"},{text:" · $(percent)%",color:"gray"}]}
