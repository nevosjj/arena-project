########################################################
## Chiamata da arenaproject:effects/disarm/clear      ##
## Macro: arenaproject:game_memory disarm_end (ID)    ##
## Toglie la spada di quel giocatore e la sua scritta ##
########################################################

$execute at @e[type=item_display,tag=disarm.sword,scores={ap.ID=$(ID)}] run particle crit ~ ~ ~ 0.1 0.3 0.1 0.1 8 force
$execute as @e[type=item_display,tag=disarm.sword,scores={ap.ID=$(ID)}] run function arenaproject:effects/disarm/sword/remove
$execute as @e[type=text_display,tag=disarm.label,scores={ap.ID=$(ID)}] run function arenaproject:effects/disarm/sword/remove
