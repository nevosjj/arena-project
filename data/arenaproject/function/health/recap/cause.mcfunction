######################################################
## Chiamata da arenaproject:health/recap/show       ##
## Macro: arenaproject:recap data.killer (who, how) ##
######################################################

$data modify storage arenaproject:recap cause set value [{text:"Ucciso da ",color:"gray"},{text:"$(who)",color:"white"},{text:" con ",color:"gray"},{text:"$(how)",color:"white"}]
