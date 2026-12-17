#################################################################
## Chiamata da arenaproject:skills/list/offensive/tornado/tick ##
## Esecutore e posizione: il marker (la base del tornado)      ##
## Macro: spin, spinBack (angolo della grafica e il contrario) ##
## Imbuto di 6 anelli alto 4 blocchi, largo da 0.4 a 2.8 (sta  ##
## dentro il raggio di 3). Ogni anello: 2 punti opposti, verso ##
## alternato da un anello all'altro, sfasato di 30°            ##
#################################################################

# Anello 1 (h 0.1, r 0.4)
$execute rotated $(spin) 0 run particle falling_dust{block_state:"minecraft:sand"} ^ ^0.1 ^0.4 0 0 0 0 1
$execute rotated $(spin) 0 run particle falling_dust{block_state:"minecraft:sand"} ^ ^0.1 ^-0.4 0 0 0 0 1
$execute rotated $(spin) 0 run particle cloud ^ ^0.1 ^0.4 0 0 0 0 1
$execute rotated $(spin) 0 run particle cloud ^ ^0.1 ^-0.4 0 0 0 0 1

# Anello 2 (h 0.8, r 0.88)
$execute rotated $(spinBack) 0 rotated ~30 0 run particle falling_dust{block_state:"minecraft:sand"} ^ ^0.8 ^0.88 0 0 0 0 1
$execute rotated $(spinBack) 0 rotated ~30 0 run particle falling_dust{block_state:"minecraft:sand"} ^ ^0.8 ^-0.88 0 0 0 0 1
$execute rotated $(spinBack) 0 rotated ~30 0 run particle cloud ^ ^0.8 ^0.88 0 0 0 0 1
$execute rotated $(spinBack) 0 rotated ~30 0 run particle cloud ^ ^0.8 ^-0.88 0 0 0 0 1

# Anello 3 (h 1.6, r 1.36)
$execute rotated $(spin) 0 rotated ~60 0 run particle falling_dust{block_state:"minecraft:sand"} ^ ^1.6 ^1.36 0 0 0 0 1
$execute rotated $(spin) 0 rotated ~60 0 run particle falling_dust{block_state:"minecraft:sand"} ^ ^1.6 ^-1.36 0 0 0 0 1
$execute rotated $(spin) 0 rotated ~60 0 run particle cloud ^ ^1.6 ^1.36 0 0 0 0 1
$execute rotated $(spin) 0 rotated ~60 0 run particle cloud ^ ^1.6 ^-1.36 0 0 0 0 1

# Anello 4 (h 2.4, r 1.84)
$execute rotated $(spinBack) 0 rotated ~90 0 run particle falling_dust{block_state:"minecraft:sand"} ^ ^2.4 ^1.84 0 0 0 0 1
$execute rotated $(spinBack) 0 rotated ~90 0 run particle falling_dust{block_state:"minecraft:sand"} ^ ^2.4 ^-1.84 0 0 0 0 1
$execute rotated $(spinBack) 0 rotated ~90 0 run particle cloud ^ ^2.4 ^1.84 0 0 0 0 1
$execute rotated $(spinBack) 0 rotated ~90 0 run particle cloud ^ ^2.4 ^-1.84 0 0 0 0 1

# Anello 5 (h 3.2, r 2.32)
$execute rotated $(spin) 0 rotated ~120 0 run particle falling_dust{block_state:"minecraft:sand"} ^ ^3.2 ^2.32 0 0 0 0 1
$execute rotated $(spin) 0 rotated ~120 0 run particle falling_dust{block_state:"minecraft:sand"} ^ ^3.2 ^-2.32 0 0 0 0 1
$execute rotated $(spin) 0 rotated ~120 0 run particle cloud ^ ^3.2 ^2.32 0 0 0 0 1
$execute rotated $(spin) 0 rotated ~120 0 run particle cloud ^ ^3.2 ^-2.32 0 0 0 0 1

# Anello 6 (h 4.0, r 2.8)
$execute rotated $(spinBack) 0 rotated ~150 0 run particle falling_dust{block_state:"minecraft:sand"} ^ ^4.0 ^2.8 0 0 0 0 1
$execute rotated $(spinBack) 0 rotated ~150 0 run particle falling_dust{block_state:"minecraft:sand"} ^ ^4.0 ^-2.8 0 0 0 0 1
$execute rotated $(spinBack) 0 rotated ~150 0 run particle cloud ^ ^4.0 ^2.8 0 0 0 0 1
$execute rotated $(spinBack) 0 rotated ~150 0 run particle cloud ^ ^4.0 ^-2.8 0 0 0 0 1
