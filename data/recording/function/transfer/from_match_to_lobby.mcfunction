##########################################################
## Chiamata da recording:actions/start_recording        ##
## Macro: match_recorder:data actual_match (index)      ##
## Salva la partita nello storage della lobby           ##
## Slot ancora inesistente (lista non piena): append    ##
##########################################################

$execute unless data storage nevlobby:records elements[$(index)] run return run data modify storage nevlobby:records elements append from storage match_recorder:data actual_match
$data modify storage nevlobby:records elements[$(index)] set from storage match_recorder:data actual_match
