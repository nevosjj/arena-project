#####################################################################
## Chiamata da arenaproject:skills/auxiliary/ground_ring/show      ##
## Posizione: il centro | Rotazione: angolo del primo punto        ##
## Macro: range                                                    ##
## 4 punti a 90°, verdi per ground_ring.ally e rossi per gli altri ##
#####################################################################

$execute rotated ~ 0 run particle dust{color:[0.55,1.0,0.45],scale:1.2} ^ ^ ^$(range) 0 0 0 0 1 force @a[tag=ground_ring.ally]
$execute rotated ~ 0 run particle dust{color:[1.0,0.45,0.45],scale:1.2} ^ ^ ^$(range) 0 0 0 0 1 force @a[tag=!ground_ring.ally]
$execute rotated ~90 0 run particle dust{color:[0.55,1.0,0.45],scale:1.2} ^ ^ ^$(range) 0 0 0 0 1 force @a[tag=ground_ring.ally]
$execute rotated ~90 0 run particle dust{color:[1.0,0.45,0.45],scale:1.2} ^ ^ ^$(range) 0 0 0 0 1 force @a[tag=!ground_ring.ally]
$execute rotated ~180 0 run particle dust{color:[0.55,1.0,0.45],scale:1.2} ^ ^ ^$(range) 0 0 0 0 1 force @a[tag=ground_ring.ally]
$execute rotated ~180 0 run particle dust{color:[1.0,0.45,0.45],scale:1.2} ^ ^ ^$(range) 0 0 0 0 1 force @a[tag=!ground_ring.ally]
$execute rotated ~270 0 run particle dust{color:[0.55,1.0,0.45],scale:1.2} ^ ^ ^$(range) 0 0 0 0 1 force @a[tag=ground_ring.ally]
$execute rotated ~270 0 run particle dust{color:[1.0,0.45,0.45],scale:1.2} ^ ^ ^$(range) 0 0 0 0 1 force @a[tag=!ground_ring.ally]
