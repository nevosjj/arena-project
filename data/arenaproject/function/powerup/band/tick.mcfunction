##################################################################
## Chiamata da arenaproject:tick/main                           ##
## Esecutore e posizione: il marker della fascia                ##
## Macro: i suoi data (ID, type, particle)                      ##
## Fascia ai fianchi di chi ha bevuto la pozione: 3 scie alla   ##
## stessa velocità, una un po' avanti, una in mezzo e una un    ##
## po' indietro. Finito il tag powerup.<type> si toglie da sola ##
##################################################################

$execute unless entity @a[tag=powerup.$(type),scores={ap.ID=$(ID)},limit=1] run return run kill @s

# Segue il giocatore ruotando
$execute positioned as @a[tag=powerup.$(type),scores={ap.ID=$(ID)},limit=1] run tp @s ~ ~ ~ ~15 ~

# Scie
$execute at @s rotated ~20 0 run particle $(particle) ^ ^1.05 ^0.6 0 0 0 0 1
$execute at @s rotated ~ 0 run particle $(particle) ^ ^0.9 ^0.6 0 0 0 0 1
$execute at @s rotated ~-20 0 run particle $(particle) ^ ^0.75 ^0.6 0 0 0 0 1
