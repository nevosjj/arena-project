###################################################
## Chiamata da arenaproject:recording/recap/sort ##
## Macro: arenaproject:recap pick (who, what)    ##
###################################################

$data remove storage arenaproject:recap data.hits[{who:"$(who)",what:"$(what)"}]
