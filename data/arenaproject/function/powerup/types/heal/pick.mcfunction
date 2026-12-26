#######################################################################
## Chiamata da arenaproject:powerup/logic/pick                       ##
## Esecutore: il giocatore                                           ##
## Macro: arenaproject:match_data mode.powerups[heal]                ##
##        (power, barrier, barrierDuration)                          ##
## Ringiovanimento. Cura rigenerativa: $(power) nella pool di        ##
## ap.stat.regeneration_pool (arenaproject:health/regeneration/add). ##
## Barriera: $(barrier) HP per $(barrierDuration) tick               ##
#######################################################################

# Feedback
particle totem_of_undying ~ ~1.2 ~ 0.2 0.3 0.2 0.3 10 force
playsound block.beacon.power_select player @a ~ ~ ~ 1.5 1.6
playsound block.amethyst_block.chime player @a ~ ~ ~ 2 1.2

# Cura rigenerativa (si somma alla pool già presente)
$function arenaproject:health/regeneration/add {power:$(power),name:"Pozione del Ringiovanimento",playerName:""}

# Barriera
$function arenaproject:effects/barrier/apply {amount:$(barrier),duration:$(barrierDuration)}
