############################################################################
## Chiamata da arenaproject:health/auxiliary/attack_hurt, prima del danno ##
## Esecutore: la vittima | attaccante: damage.dealer                      ##
## Attacco extra sul colpo: attackBonus% di ap.stat.attack                ##
## (provider arenaproject:skills/slime_punch/attack).                     ##
## Segna il marker dell'attaccante (slime_punch.this) per slime_punch/hit ##
############################################################################

execute store result storage arenaproject:game_memory slime_punch.ID int 1 run scoreboard players get @a[tag=damage.dealer,limit=1] ap.ID
execute store result storage arenaproject:game_memory slime_punch.attack int 1 run scoreboard players get @a[tag=damage.dealer,limit=1] ap.stat.attack
function arenaproject:skills/list/utility/slime_punch/find with storage arenaproject:game_memory slime_punch
data modify storage arenaproject:game_memory slime_punch.bonus set from entity @e[type=marker,tag=slime_punch.this,limit=1] data.attackBonus
execute store result score @s ap.melee_damage run compute entity @s integer arenaproject:skills/slime_punch/attack
data remove storage arenaproject:game_memory slime_punch
