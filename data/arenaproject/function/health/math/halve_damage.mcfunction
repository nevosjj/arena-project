###########################################################################################
## Chiamata da arenaproject:health/math/incoming_damage                                  ##
## Esecutore: chi subisce il danno                                                       ##
## Riduce ap.incoming_damage in base a ap.stat.defense (minimo 0)                        ##
## Provider: arenaproject:health/damage/defense, arenaproject:health/damage/halved_total ##
###########################################################################################

# Danno assorbito dalla difesa (poststat), PRIMA di ridurre ap.incoming_damage
execute store result score @s ap.poststat.damage_halved run compute entity @s integer arenaproject:health/damage/halved_total

# Danno ridotto: ap.incoming_damage * max(0, 100 - ap.stat.defense) / 100
execute store result score @s ap.incoming_damage run compute entity @s integer arenaproject:health/damage/defense
