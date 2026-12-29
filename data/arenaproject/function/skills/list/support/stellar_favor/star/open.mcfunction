##########################################################################
## Chiamata da arenaproject:skills/list/support/stellar_favor/star/tick ##
## Esecutore: una parte appena nata, ancora minuscola                   ##
## Prende la sua forma aperta (data.open) in 8 tick                     ##
##########################################################################

tag @s add stellar_favor.opened
data modify entity @s transformation set from entity @s data.open
data merge entity @s {start_interpolation:0,interpolation_duration:8}
