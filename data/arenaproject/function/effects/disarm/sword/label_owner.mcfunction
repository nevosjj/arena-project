###############################################################
## Chiamata da arenaproject:effects/disarm/sword/label_check ##
## Esecutore: la scritta | Macro: disarm_check (ID)          ##
###############################################################

$execute unless entity @a[tag=in_game,scores={ap.ID=$(ID),ap.effect.disarmed=0..}] run function arenaproject:effects/disarm/sword/remove
