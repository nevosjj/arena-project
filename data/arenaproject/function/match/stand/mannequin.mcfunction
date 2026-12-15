##########################################################
## Chiamata da arenaproject:match/stand/start           ##
## Macro: x (posizione sullo stand), index (posto in    ##
## arenaproject:stand winners)                          ##
## Prepara il nome del vincitore e chiama il summon     ##
##########################################################

$data modify storage arenaproject:stand args set value {x:"$(x)"}
$data modify storage arenaproject:stand args.name set from storage arenaproject:stand winners[$(index)]
function arenaproject:match/stand/summon with storage arenaproject:stand args
data remove storage arenaproject:stand args
