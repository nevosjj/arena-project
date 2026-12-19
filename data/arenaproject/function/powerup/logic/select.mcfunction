############################################################
## Chiamata da arenaproject:powerup/logic/announce        ##
## Macro: arenaproject:game_memory temporary.powerup      ##
## Copia il tipo scelto (ID, nome, colori), le coordinate ##
## (indici negativi), i secondi di anteprima e il lato.   ##
############################################################

# Tipo
$data modify storage arenaproject:game_memory temporary.powerup.type set from storage arenaproject:game_memory temporary.powerup.pool[-$(typeIndex)].name
$data modify storage arenaproject:game_memory temporary.powerup.displayName set from storage arenaproject:game_memory temporary.powerup.pool[-$(typeIndex)].displayName
$data modify storage arenaproject:game_memory temporary.powerup.smallName set from storage arenaproject:game_memory temporary.powerup.pool[-$(typeIndex)].smallName
$data modify storage arenaproject:game_memory temporary.powerup.color set from storage arenaproject:game_memory temporary.powerup.pool[-$(typeIndex)].color
$data modify storage arenaproject:game_memory temporary.powerup.glowColor set from storage arenaproject:game_memory temporary.powerup.pool[-$(typeIndex)].glowColor
$data modify storage arenaproject:game_memory temporary.powerup.dust set from storage arenaproject:game_memory temporary.powerup.pool[-$(typeIndex)].dust
$data modify storage arenaproject:game_memory temporary.powerup.dustTo set from storage arenaproject:game_memory temporary.powerup.pool[-$(typeIndex)].dustTo

# Punto
$data modify storage arenaproject:game_memory temporary.powerup.pos set from storage arenaproject:map_data current.powerup_spawns[-$(spawnIndex)]

# Anteprima
data modify storage arenaproject:game_memory temporary.powerup.warning set from storage arenaproject:match_data mode.powerupWarning
data modify storage arenaproject:game_memory temporary.powerup.size set from storage arenaproject:match_data mode.powerupSize
