#############################################################################################
## Chiamata da arenaproject:skills/list/offensive/melon_cannon/slice/tick, negli ultimi 3s ##
## Esecutore: una fetta                                                                    ##
## 4 tick visibile, 4 tick nascosta                                                        ##
#############################################################################################

scoreboard players add @s ap.temp2 1
execute if score @s ap.temp2 matches 4 run data modify entity @s view_range set value 0f
execute if score @s ap.temp2 matches 8.. run data modify entity @s view_range set value 1f
execute if score @s ap.temp2 matches 8.. run scoreboard players set @s ap.temp2 0
