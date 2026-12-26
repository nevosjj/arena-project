########################################################################
## Chiamata da arenaproject:skills/list/support/regen_dispenser/tick  ##
## Esecutore e posizione: il marker del cerchio                       ##
## (centro del dispenser) | Macro: i suoi data                        ##
## Gira su se stesso di 6° a tick e disegna 6 punti a                 ##
## 60° sul bordo del raggio, all'altezza dei piedi:                   ##
## un giro completo ogni 10 tick.                                     ##
## Verde per gli alleati (stesso teamID), rosso per gli altri: stessi ##
## colori e tag di arenaproject:skills/auxiliary/ground_ring          ##
########################################################################

# Rotazione
rotate @s ~6 0

# Punti (piedi del caster = centro -1, +0.1)
$tag @a[tag=in_game,scores={ap.teamID=$(teamID)}] add ground_ring.ally
$execute rotated ~ 0 run particle dust{color:[0.55,1.0,0.45],scale:1.2} ^ ^-0.9 ^$(range) 0 0 0 0 1 force @a[tag=ground_ring.ally]
$execute rotated ~ 0 run particle dust{color:[1.0,0.45,0.45],scale:1.2} ^ ^-0.9 ^$(range) 0 0 0 0 1 force @a[tag=!ground_ring.ally]
$execute rotated ~60 0 run particle dust{color:[0.55,1.0,0.45],scale:1.2} ^ ^-0.9 ^$(range) 0 0 0 0 1 force @a[tag=ground_ring.ally]
$execute rotated ~60 0 run particle dust{color:[1.0,0.45,0.45],scale:1.2} ^ ^-0.9 ^$(range) 0 0 0 0 1 force @a[tag=!ground_ring.ally]
$execute rotated ~120 0 run particle dust{color:[0.55,1.0,0.45],scale:1.2} ^ ^-0.9 ^$(range) 0 0 0 0 1 force @a[tag=ground_ring.ally]
$execute rotated ~120 0 run particle dust{color:[1.0,0.45,0.45],scale:1.2} ^ ^-0.9 ^$(range) 0 0 0 0 1 force @a[tag=!ground_ring.ally]
$execute rotated ~180 0 run particle dust{color:[0.55,1.0,0.45],scale:1.2} ^ ^-0.9 ^$(range) 0 0 0 0 1 force @a[tag=ground_ring.ally]
$execute rotated ~180 0 run particle dust{color:[1.0,0.45,0.45],scale:1.2} ^ ^-0.9 ^$(range) 0 0 0 0 1 force @a[tag=!ground_ring.ally]
$execute rotated ~240 0 run particle dust{color:[0.55,1.0,0.45],scale:1.2} ^ ^-0.9 ^$(range) 0 0 0 0 1 force @a[tag=ground_ring.ally]
$execute rotated ~240 0 run particle dust{color:[1.0,0.45,0.45],scale:1.2} ^ ^-0.9 ^$(range) 0 0 0 0 1 force @a[tag=!ground_ring.ally]
$execute rotated ~300 0 run particle dust{color:[0.55,1.0,0.45],scale:1.2} ^ ^-0.9 ^$(range) 0 0 0 0 1 force @a[tag=ground_ring.ally]
$execute rotated ~300 0 run particle dust{color:[1.0,0.45,0.45],scale:1.2} ^ ^-0.9 ^$(range) 0 0 0 0 1 force @a[tag=!ground_ring.ally]
tag @a remove ground_ring.ally
