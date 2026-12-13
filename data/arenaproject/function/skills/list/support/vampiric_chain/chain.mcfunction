#################################################################
## Chiamato da vampiric_chain/tick (ogni 2 tick)               ##
## Disegna la catena tra utente e bersaglio (trail particle)   ##
## Alterna la direzione in base a ap.bool:                     ##
##   ap.bool != 1 -> bersaglio -> utente                       ##
##   ap.bool == 1 -> utente -> bersaglio                       ##
#################################################################

## Direzione
$execute unless score @s ap.bool matches 1 run function arenaproject:skills/list/support/vampiric_chain/trail {from:"vampiric_chain_target.$(ID)",to:"vampiric_chain_user.$(ID)",color:6491927,duration:8,count:4}
$execute if score @s ap.bool matches 1 run function arenaproject:skills/list/support/vampiric_chain/trail {from:"vampiric_chain_user.$(ID)",to:"vampiric_chain_target.$(ID)",color:6491927,duration:8,count:4}

# Suono di sottofondo
playsound minecraft:block.chain.place player @a ~ ~ ~ 0.1 1.6

## Alterna ap.bool (0/assente -> 1, 1 -> 0)
execute store success score @s ap.bool unless score @s ap.bool matches 1

## Reset
scoreboard players reset @s ap.temp
scoreboard players reset @s ap.temp2
