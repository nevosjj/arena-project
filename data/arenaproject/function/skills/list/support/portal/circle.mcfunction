################################################################
## Chiamata da arenaproject:skills/list/support/portal/visual ##
## Posizione: il marker del portale | Macro: spin (gradi)     ##
## Cerchio a terra, raggio 0.9: dust viola e witch            ##
################################################################

$execute rotated $(spin) 0 rotated ~0 0 run particle dust{color:[0.5,0.1,0.85],scale:0.9} ^ ^0.05 ^0.9 0 0 0 0 1 force @a[tag=portal.viewer]
$execute rotated $(spin) 0 rotated ~60 0 run particle dust{color:[0.5,0.1,0.85],scale:0.9} ^ ^0.05 ^0.9 0 0 0 0 1 force @a[tag=portal.viewer]
$execute rotated $(spin) 0 rotated ~120 0 run particle dust{color:[0.5,0.1,0.85],scale:0.9} ^ ^0.05 ^0.9 0 0 0 0 1 force @a[tag=portal.viewer]
$execute rotated $(spin) 0 rotated ~180 0 run particle dust{color:[0.5,0.1,0.85],scale:0.9} ^ ^0.05 ^0.9 0 0 0 0 1 force @a[tag=portal.viewer]
$execute rotated $(spin) 0 rotated ~240 0 run particle dust{color:[0.5,0.1,0.85],scale:0.9} ^ ^0.05 ^0.9 0 0 0 0 1 force @a[tag=portal.viewer]
$execute rotated $(spin) 0 rotated ~300 0 run particle dust{color:[0.5,0.1,0.85],scale:0.9} ^ ^0.05 ^0.9 0 0 0 0 1 force @a[tag=portal.viewer]
$execute rotated $(spin) 0 rotated ~30 0 run particle witch ^ ^0.05 ^0.9 0 0 0 0 1 force @a[tag=portal.viewer]
$execute rotated $(spin) 0 rotated ~210 0 run particle witch ^ ^0.05 ^0.9 0 0 0 0 1 force @a[tag=portal.viewer]
