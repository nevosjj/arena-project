################################################
## Chiamata da arenaproject:powerup/ring/tick ##
## Posizione: il marker della pozione         ##
## Macro: spin (gradi), dust (colore)         ##
## Cerchio a terra, raggio 2.5                ##
################################################

$execute rotated $(spin) 0 rotated ~0 0 run particle dust{color:$(dust),scale:1.2} ^ ^0.05 ^2.5 0 0 0 0 1 force
$execute rotated $(spin) 0 rotated ~45 0 run particle dust{color:$(dust),scale:1.2} ^ ^0.05 ^2.5 0 0 0 0 1 force
$execute rotated $(spin) 0 rotated ~90 0 run particle dust{color:$(dust),scale:1.2} ^ ^0.05 ^2.5 0 0 0 0 1 force
$execute rotated $(spin) 0 rotated ~135 0 run particle dust{color:$(dust),scale:1.2} ^ ^0.05 ^2.5 0 0 0 0 1 force
$execute rotated $(spin) 0 rotated ~180 0 run particle dust{color:$(dust),scale:1.2} ^ ^0.05 ^2.5 0 0 0 0 1 force
$execute rotated $(spin) 0 rotated ~225 0 run particle dust{color:$(dust),scale:1.2} ^ ^0.05 ^2.5 0 0 0 0 1 force
$execute rotated $(spin) 0 rotated ~270 0 run particle dust{color:$(dust),scale:1.2} ^ ^0.05 ^2.5 0 0 0 0 1 force
$execute rotated $(spin) 0 rotated ~315 0 run particle dust{color:$(dust),scale:1.2} ^ ^0.05 ^2.5 0 0 0 0 1 force
