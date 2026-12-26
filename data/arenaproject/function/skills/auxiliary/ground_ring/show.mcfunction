######################################################################
## Chiamata da tornado/damage || golden_apple/marker ||             ##
## magnetic_impulse/init                                            ##
## Uso: function ... with entity <marker dell'abilità> data         ##
## Posizione: il centro del cerchio, poco sopra il terreno          ##
## Macro: teamID (di chi ha lanciato), range (raggio)               ##
## Cerchio del raggio, una volta sola (40 punti): verde chiaro per  ##
## la squadra di chi ha lanciato, rosso chiaro per tutti gli altri. ##
## Conta ap.teamID, non la squadra vanilla: vale anche in FFA       ##
######################################################################

$tag @a[tag=in_game,scores={ap.teamID=$(teamID)}] add ground_ring.ally
$execute rotated 0 0 run function arenaproject:skills/auxiliary/ground_ring/dots {range:$(range)}
$execute rotated 9 0 run function arenaproject:skills/auxiliary/ground_ring/dots {range:$(range)}
$execute rotated 18 0 run function arenaproject:skills/auxiliary/ground_ring/dots {range:$(range)}
$execute rotated 27 0 run function arenaproject:skills/auxiliary/ground_ring/dots {range:$(range)}
$execute rotated 36 0 run function arenaproject:skills/auxiliary/ground_ring/dots {range:$(range)}
$execute rotated 45 0 run function arenaproject:skills/auxiliary/ground_ring/dots {range:$(range)}
$execute rotated 54 0 run function arenaproject:skills/auxiliary/ground_ring/dots {range:$(range)}
$execute rotated 63 0 run function arenaproject:skills/auxiliary/ground_ring/dots {range:$(range)}
$execute rotated 72 0 run function arenaproject:skills/auxiliary/ground_ring/dots {range:$(range)}
$execute rotated 81 0 run function arenaproject:skills/auxiliary/ground_ring/dots {range:$(range)}
tag @a remove ground_ring.ally
