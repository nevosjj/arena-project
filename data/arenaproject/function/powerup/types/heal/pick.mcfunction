#######################################################################
## Chiamata da arenaproject:powerup/logic/pick                       ##
## Esecutore: il giocatore                                           ##
## Macro: arenaproject:match_data/1v1 powerups[heal] (power)         ##
## Cura rigenerativa: $(power) nella pool di                         ##
## ap.stat.regeneration_pool (arenaproject:health/regeneration/add). ##
#######################################################################

# Feedback
particle totem_of_undying ~ ~1.2 ~ 0.2 0.3 0.2 0.3 10 force
playsound minecraft:block.trial_spawner.open_shutter voice @a ~ ~ ~ 2 1

# Cura rigenerativa (si somma alla pool già presente)
$function arenaproject:health/regeneration/add {power:$(power)}
