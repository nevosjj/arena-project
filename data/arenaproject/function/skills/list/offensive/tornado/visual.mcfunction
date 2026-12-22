#################################################################
## Chiamata da arenaproject:skills/list/offensive/tornado/tick ##
## Esecutore e posizione: il marker (la base del tornado)      ##
## Macro: spin (angolo della grafica, gira di 24° a tick)      ##
## Imbuto alto 4 blocchi, largo da 0.35 a 2.6 (sta dentro il   ##
## raggio di 3), fatto da 3 bracci a spirale (a 120° l'uno     ##
## dall'altro): un punto per braccio a ogni livello, 8         ##
## livelli, ognuno ruotato di 25° più del precedente. Tutto    ##
## gira nello stesso verso: le scie dei punti disegnano le     ##
## spire. Vento bianco che sfuma nel grigio, più grosso in     ##
## alto; detriti di sabbia alla base                           ##
#################################################################

# Livello 1 (h 0.15, r 0.35)
$execute rotated $(spin) 0 rotated ~0 0 run particle dust_color_transition{from_color:[1.0,1.0,1.0],to_color:[0.55,0.6,0.68],scale:1.0} ^ ^0.15 ^0.35 0 0 0 0 1
$execute rotated $(spin) 0 rotated ~120 0 run particle dust_color_transition{from_color:[1.0,1.0,1.0],to_color:[0.55,0.6,0.68],scale:1.0} ^ ^0.15 ^0.35 0 0 0 0 1
$execute rotated $(spin) 0 rotated ~240 0 run particle dust_color_transition{from_color:[1.0,1.0,1.0],to_color:[0.55,0.6,0.68],scale:1.0} ^ ^0.15 ^0.35 0 0 0 0 1

# Livello 2 (h 0.7, r 0.67)
$execute rotated $(spin) 0 rotated ~25 0 run particle dust_color_transition{from_color:[1.0,1.0,1.0],to_color:[0.55,0.6,0.68],scale:1.15} ^ ^0.7 ^0.67 0 0 0 0 1
$execute rotated $(spin) 0 rotated ~145 0 run particle dust_color_transition{from_color:[1.0,1.0,1.0],to_color:[0.55,0.6,0.68],scale:1.15} ^ ^0.7 ^0.67 0 0 0 0 1
$execute rotated $(spin) 0 rotated ~265 0 run particle dust_color_transition{from_color:[1.0,1.0,1.0],to_color:[0.55,0.6,0.68],scale:1.15} ^ ^0.7 ^0.67 0 0 0 0 1

# Livello 3 (h 1.25, r 0.99)
$execute rotated $(spin) 0 rotated ~50 0 run particle dust_color_transition{from_color:[1.0,1.0,1.0],to_color:[0.55,0.6,0.68],scale:1.3} ^ ^1.25 ^0.99 0 0 0 0 1
$execute rotated $(spin) 0 rotated ~170 0 run particle dust_color_transition{from_color:[1.0,1.0,1.0],to_color:[0.55,0.6,0.68],scale:1.3} ^ ^1.25 ^0.99 0 0 0 0 1
$execute rotated $(spin) 0 rotated ~290 0 run particle dust_color_transition{from_color:[1.0,1.0,1.0],to_color:[0.55,0.6,0.68],scale:1.3} ^ ^1.25 ^0.99 0 0 0 0 1

# Livello 4 (h 1.8, r 1.31)
$execute rotated $(spin) 0 rotated ~75 0 run particle dust_color_transition{from_color:[1.0,1.0,1.0],to_color:[0.55,0.6,0.68],scale:1.45} ^ ^1.8 ^1.31 0 0 0 0 1
$execute rotated $(spin) 0 rotated ~195 0 run particle dust_color_transition{from_color:[1.0,1.0,1.0],to_color:[0.55,0.6,0.68],scale:1.45} ^ ^1.8 ^1.31 0 0 0 0 1
$execute rotated $(spin) 0 rotated ~315 0 run particle dust_color_transition{from_color:[1.0,1.0,1.0],to_color:[0.55,0.6,0.68],scale:1.45} ^ ^1.8 ^1.31 0 0 0 0 1

# Livello 5 (h 2.35, r 1.63)
$execute rotated $(spin) 0 rotated ~100 0 run particle dust_color_transition{from_color:[1.0,1.0,1.0],to_color:[0.55,0.6,0.68],scale:1.6} ^ ^2.35 ^1.63 0 0 0 0 1
$execute rotated $(spin) 0 rotated ~220 0 run particle dust_color_transition{from_color:[1.0,1.0,1.0],to_color:[0.55,0.6,0.68],scale:1.6} ^ ^2.35 ^1.63 0 0 0 0 1
$execute rotated $(spin) 0 rotated ~340 0 run particle dust_color_transition{from_color:[1.0,1.0,1.0],to_color:[0.55,0.6,0.68],scale:1.6} ^ ^2.35 ^1.63 0 0 0 0 1

# Livello 6 (h 2.9, r 1.95)
$execute rotated $(spin) 0 rotated ~125 0 run particle dust_color_transition{from_color:[1.0,1.0,1.0],to_color:[0.55,0.6,0.68],scale:1.75} ^ ^2.9 ^1.95 0 0 0 0 1
$execute rotated $(spin) 0 rotated ~245 0 run particle dust_color_transition{from_color:[1.0,1.0,1.0],to_color:[0.55,0.6,0.68],scale:1.75} ^ ^2.9 ^1.95 0 0 0 0 1
$execute rotated $(spin) 0 rotated ~365 0 run particle dust_color_transition{from_color:[1.0,1.0,1.0],to_color:[0.55,0.6,0.68],scale:1.75} ^ ^2.9 ^1.95 0 0 0 0 1

# Livello 7 (h 3.45, r 2.27)
$execute rotated $(spin) 0 rotated ~150 0 run particle dust_color_transition{from_color:[1.0,1.0,1.0],to_color:[0.55,0.6,0.68],scale:1.9} ^ ^3.45 ^2.27 0 0 0 0 1
$execute rotated $(spin) 0 rotated ~270 0 run particle dust_color_transition{from_color:[1.0,1.0,1.0],to_color:[0.55,0.6,0.68],scale:1.9} ^ ^3.45 ^2.27 0 0 0 0 1
$execute rotated $(spin) 0 rotated ~390 0 run particle dust_color_transition{from_color:[1.0,1.0,1.0],to_color:[0.55,0.6,0.68],scale:1.9} ^ ^3.45 ^2.27 0 0 0 0 1

# Livello 8 (h 4.0, r 2.6)
$execute rotated $(spin) 0 rotated ~175 0 run particle dust_color_transition{from_color:[1.0,1.0,1.0],to_color:[0.55,0.6,0.68],scale:2.0} ^ ^4.0 ^2.6 0 0 0 0 1
$execute rotated $(spin) 0 rotated ~295 0 run particle dust_color_transition{from_color:[1.0,1.0,1.0],to_color:[0.55,0.6,0.68],scale:2.0} ^ ^4.0 ^2.6 0 0 0 0 1
$execute rotated $(spin) 0 rotated ~415 0 run particle dust_color_transition{from_color:[1.0,1.0,1.0],to_color:[0.55,0.6,0.68],scale:2.0} ^ ^4.0 ^2.6 0 0 0 0 1

# Detriti alla base (due a tick, in punti a caso)
particle dust{color:[0.78,0.7,0.52],scale:1.0} ~ ~0.15 ~ 0.6 0.05 0.6 0 2
