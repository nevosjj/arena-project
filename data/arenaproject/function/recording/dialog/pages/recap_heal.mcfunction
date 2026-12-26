################################################################
## Chiamata da arenaproject:recording/dialog/pages/recap_loop ##
## Macro: un giocatore di round.recap (healed)                ##
################################################################

$data modify storage arenaproject:recording_view line set value [{text:""},{text:"Cure ricevute: ",color:"gray"},{text:"$(healed)",color:"green"}]
