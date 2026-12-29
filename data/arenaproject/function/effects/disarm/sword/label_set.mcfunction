#############################################################################
## Chiamata da arenaproject:effects/disarm/sword/label                     ##
## Macro: arenaproject:game_memory disarm_label (ID, name, seconds, color) ##
#############################################################################

$execute as @e[type=text_display,tag=disarm.label,scores={ap.ID=$(ID)}] run data modify entity @s text set value {text:"$(name)",color:"white",extra:[{text:"\n$(seconds)s",color:"$(color)",bold:true}]}
