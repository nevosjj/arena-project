#####################################################
## Chiamata da arenaproject:effects/stun/tick      ##
## Posizione: il giocatore stordito                ##
## Macro: stun_halo (angle)                        ##
## Tre particelle gialle che girano sopra la testa ##
#####################################################

$execute rotated $(angle) 0 positioned ~ ~2.15 ~ run particle effect{color:[1.0,0.85,0.1]} ^ ^ ^0.5 0 0 0 0 1 force
$execute rotated $(angle) 0 positioned ~ ~2.15 ~ run particle effect{color:[1.0,0.85,0.1]} ^0.433 ^ ^-0.25 0 0 0 0 1 force
$execute rotated $(angle) 0 positioned ~ ~2.15 ~ run particle effect{color:[1.0,0.85,0.1]} ^-0.433 ^ ^-0.25 0 0 0 0 1 force
