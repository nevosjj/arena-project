##########################################################################
## Chiamata da arenaproject:health/auxiliary/attack_hurt, dopo il danno ##
## Esecutore: la vittima | attaccante: damage.dealer                    ##
## Il pugno è andato a segno: si consuma e la vittima vola.             ##
## La spinta la dà il gioco (attack_knockback dell'attaccante)          ##
##########################################################################

execute as @a[tag=damage.dealer] run function arenaproject:skills/list/utility/slime_punch/end

# Morto sul colpo: niente volo
execute if entity @s[tag=round.dead] as @e[type=marker,tag=slime_punch.this] run return run function arenaproject:skills/list/utility/slime_punch/kill

# Volo: dalla vittima, nella direzione in cui guarda l'attaccante
execute at @s rotated as @a[tag=damage.dealer,limit=1] rotated ~ 0 as @e[type=marker,tag=slime_punch.this,limit=1] run function arenaproject:skills/list/utility/slime_punch/flight/start with entity @s data
