#############################################################################
## Chiamata da arenaproject:powerup/logic/pick                             ##
## Esecutore: il giocatore                                                 ##
## Macro: arenaproject:match_data mode.powerups[berserk] (duration, bonus) ##
## +$(bonus)% danni (melee e abilità) per $(duration) tick.                ##
## Se è già attivo riparte solo il timer (non si somma).                   ##
#############################################################################

# Primo berserk: stato e anelli
execute unless entity @s[tag=powerup.berserk] run function arenaproject:powerup/types/berserk/start

# Durata
$scoreboard players set @s ap.powerup.berserk_timer $(duration)
function arenaproject:health/auxiliary/actionbar
