##########################################################
## Chiamata da arenaproject:summon/health_display       ##
## Esecutore: l'evocazione (hitbox) | Macro: hp, sprite ##
## Lo sprite è bianco per non prendere il verde del     ##
## numero.                                              ##
##########################################################

$execute on passengers if entity @s[type=text_display,tag=summon.health_display] run data modify entity @s text set value {text:"$(hp) ",color:"#A8FF9E",extra:[{type:"object",object:"atlas",atlas:"minecraft:gui",sprite:"$(sprite)",color:"white"}]}
