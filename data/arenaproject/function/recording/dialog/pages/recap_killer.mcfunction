################################################################
## Chiamata da arenaproject:recording/dialog/pages/recap_loop ##
## Macro: l'uccisore di quel giocatore (who, how)             ##
################################################################

$data modify storage arenaproject:recording_view line append value {text:"\nUcciso da ",color:"gray",extra:[{text:"$(who)",color:"white"},{text:" con "},{text:"$(how)",color:"white"}]}
