#################################################################
## Chiamato da switch/tick (ogni 2 tick)                       ##
## Scia di scambio tra utente e bersaglio (trail particle)     ##
## Alterna la direzione in base a ap.temp3:                    ##
##   ap.temp3 != 1 -> utente -> bersaglio (nera)               ##
##   ap.temp3 == 1 -> bersaglio -> utente (bianca)             ##
## ap.temp2 fa da contatore e viene azzerato qui sotto         ##
#################################################################

## Direzione
$execute unless score @s ap.temp3 matches 1 run function arenaproject:skills/list/utility/switch/trail {from:"switch_user.$(ID)",to:"switch_target.$(ID)",color:0,duration:15,count:8}
$execute if score @s ap.temp3 matches 1 run function arenaproject:skills/list/utility/switch/trail {from:"switch_target.$(ID)",to:"switch_user.$(ID)",color:16777215,duration:15,count:8}

## Alterna ap.temp3 (0/assente -> 1, 1 -> 0)
execute store success score @s ap.temp3 unless score @s ap.temp3 matches 1

## Reset
scoreboard players reset @s ap.temp2
