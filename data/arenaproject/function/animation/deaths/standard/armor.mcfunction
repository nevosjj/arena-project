################################################################
## Chiamata da animation/deaths/standard/start                ##
## Esecutore e posizione: il morto | Macro: slot, y (altezza) ##
## Copia di un pezzo della sua armatura: non si raccoglie     ##
## (PickupDelay 32767) e sparisce da sola dopo 50 tick        ##
## (Age 5950 su 6000). Slot vuoto: l'oggetto sparisce subito  ##
################################################################

$summon item ~ ~$(y) ~ {PickupDelay:32767,Age:5950s,Tags:["death.part","death.armor_new"],Item:{id:"minecraft:iron_nugget",count:1}}
$item replace entity @e[type=item,tag=death.armor_new,limit=1] contents from entity @s armor.$(slot)
execute as @e[type=item,tag=death.armor_new] run function arenaproject:animation/deaths/standard/armor_motion
