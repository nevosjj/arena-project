################################################################
## Chiamata da arenaproject:recording/dialog/pages/recap_loop ##
## Macro: un giocatore di round.recap (name, total, count)    ##
################################################################

$data modify storage arenaproject:recording_view line set value [{text:""},{text:"$(name)",color:"gold",bold:true},{text:"\nDanni subiti: ",color:"gray"},{text:"$(total)",color:"red"},{text:" · Colpi: ",color:"gray"},{text:"$(count)",color:"white"}]
