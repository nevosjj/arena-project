########################################################################
## Chiamata da arenaproject:health/types/melee_damage|ability_damage, ##
## prima della funzione danni (la morte usa                           ##
## entity.player.hurt: lo stopsound non deve tagliarla)               ##
## Esecutore: la vittima (giocatore)                                  ##
## Macro: sound, pitch (suono del tipo di danno)                      ##
## Toglie il suono vanilla e fa sentire a tutti, dalla                ##
## vittima, il colpo generico e quello del tipo.                      ##
## A round finito il danno è annullato: niente suoni                  ##
########################################################################

execute if data storage arenaproject:game_memory round{ended:1b} run return 0

# Suono vanilla
stopsound @a player entity.player.hurt

# Generico, poi quello del tipo
execute at @s run playsound item.armor.equip_leather player @a ~ ~ ~ 2 1.3
execute at @s run playsound entity.player.hurt player @a ~ ~ ~ 2 1.6
$execute at @s run playsound $(sound) player @a ~ ~ ~ 2 $(pitch)
