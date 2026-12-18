#####################################################################
## Chiamata da arenaproject:skills/list/ultimate/phoenix_egg/reset ##
## Esecutore e posizione: il marker di una Catena vampirica        ##
## Macro: i suoi data (ID del caster)                              ##
## La spezza se il giocatore che rinasce (phoenix_egg.reset) la    ##
## usa o ne è il bersaglio                                         ##
#####################################################################

$execute if entity @a[tag=phoenix_egg.reset,tag=vampiric_chain_user.$(ID)] run return run function arenaproject:skills/list/support/vampiric_chain/end with entity @s data
$execute if entity @a[tag=phoenix_egg.reset,tag=vampiric_chain_target.$(ID)] run function arenaproject:skills/list/support/vampiric_chain/end with entity @s data
