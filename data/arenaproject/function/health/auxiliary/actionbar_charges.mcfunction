####################################################################
## Chiamata da arenaproject:health/auxiliary/actionbar_effects || ##
## actionbar_charging                                             ##
## Esecutore: un giocatore della partita                          ##
## Macro: type (tipo dell'abilità), objective (cariche), color    ##
## L'icona è quella dell'abilità equipaggiata di quel tipo        ##
####################################################################

execute store result storage arenaproject:game_memory bar.charges.ID int 1 run scoreboard players get @s ap.ID
$data modify storage arenaproject:game_memory bar.charges merge value {type:"$(type)",objective:"$(objective)",color:"$(color)"}
function arenaproject:health/auxiliary/actionbar_charges_part with storage arenaproject:game_memory bar.charges
data remove storage arenaproject:game_memory bar.charges
