#################################################################
## Chiamato da vampiric_chain/chain                            ##
## Salva nel data del marker le coordinate di arrivo ($(to))   ##
## e genera la particella dalla posizione di $(from)           ##
## Parametri: from, to, color (RGB intero), duration, count    ##
## ATTENZIONE: sovrascrive ap.temp2                            ##
#################################################################

## Parametri particella
$data modify entity @s data.color set value $(color)
$data modify entity @s data.duration set value $(duration)
$data modify entity @s data.count set value $(count)

## Coordinate di arrivo
$data modify entity @s data.x set from entity @a[limit=1,tag=$(to)] Pos[0]
$data modify entity @s data.z set from entity @a[limit=1,tag=$(to)] Pos[2]
# Y alzata di 1 blocco (all'altezza del busto)
$execute store result score @s ap.temp2 run data get entity @a[limit=1,tag=$(to)] Pos[1] 100
scoreboard players add @s ap.temp2 100
execute store result entity @s data.y double 0.01 run scoreboard players get @s ap.temp2

## Particella
$execute at @a[limit=1,tag=$(from)] run function arenaproject:skills/list/support/vampiric_chain/particle with entity @s data
