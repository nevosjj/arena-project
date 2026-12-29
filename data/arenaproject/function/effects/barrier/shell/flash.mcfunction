############################################################################
## Chiamata da arenaproject:effects/barrier/shell/hit                     ##
## Posizione: il giocatore | Rotazione: verso la fonte del colpo          ##
## Macro: ID                                                              ##
## Si accendono le pareti entro 50 gradi da quella direzione: una, o due  ##
## se il colpo arriva dallo spigolo. (0.845 = distanza tra due punti a un ##
## blocco dal centro, separati da 50 gradi)                               ##
############################################################################

$execute as @e[type=text_display,tag=barrier.wall,scores={ap.ID=$(ID)}] positioned as @s positioned ^ ^ ^1 rotated as @s positioned ^ ^ ^-1 if entity @s[distance=..0.845] run function arenaproject:effects/barrier/shell/light
particle block{block_state:"minecraft:yellow_stained_glass"} ^ ^1.2 ^0.63 0.15 0.3 0.15 0 8 force
