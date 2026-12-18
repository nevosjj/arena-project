##################################################################
## Chiamata da slime_punch/splat/tick                           ##
## Esecutore: un pezzo dello schizzo                            ##
## Macro: shape (full, sag, none), ticks (durata del passaggio) ##
##################################################################

$data modify entity @s interpolation_duration set value $(ticks)
$data modify entity @s transformation merge from entity @s data.$(shape)
data modify entity @s start_interpolation set value 0
