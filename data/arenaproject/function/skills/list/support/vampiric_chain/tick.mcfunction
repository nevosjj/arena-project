############################################################################
## Chiamata da arenaproject:tick/skills                                   ##
## Esecutore: il marker | Macro: i suoi data (ID, range)                  ##
## Segue chi ha lanciato, a qualsiasi distanza (teletrasporti compresi).  ##
## La catena si spezza a fine durata, se il bersaglio è oltre range, o se ##
## muore uno dei due (in 2v2 il round continua)                           ##
############################################################################

## Teletrasporto (proprietario)
$tp @s @a[limit=1,tag=vampiric_chain_user.$(ID)]

## Durata (score sul marker, preso da data.duration): a 0 la catena si spezza
execute if score @s ap.duration.support matches ..0 run return run function arenaproject:skills/list/support/vampiric_chain/end with entity @s data
scoreboard players remove @s ap.duration.support 1

## Morto uno dei due
$execute if entity @a[tag=round.dead,tag=vampiric_chain_user.$(ID)] run return run function arenaproject:skills/list/support/vampiric_chain/end with entity @s data
$execute if entity @a[tag=round.dead,tag=vampiric_chain_target.$(ID)] run return run function arenaproject:skills/list/support/vampiric_chain/end with entity @s data

## Controllo distanza bersaglio (dalla posizione nuova)
$execute at @s if entity @a[distance=$(range)..,limit=1,tag=vampiric_chain_target.$(ID)] run return run function arenaproject:skills/list/support/vampiric_chain/end with entity @s data 

## temp++ 
scoreboard players add @s ap.temp 1

## Arco del raggio (ogni 2 tick, solo per l'utente)
execute if score @s ap.temp matches 2.. run function arenaproject:skills/list/support/vampiric_chain/arc_start with entity @s data

## Creazione catena (ogni 2 tick)
execute if score @s ap.temp matches 2.. run function arenaproject:skills/list/support/vampiric_chain/chain with entity @s data