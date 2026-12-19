##############################################################
## Chiamata da arenaproject:animation/deaths/general/timer  ##
## Esecutore: il marker del timer | Macro: i suoi data (ID) ##
## Il marker si toglie prima: check_life può arrivare fino  ##
## alla fine della partita                                  ##
##############################################################

scoreboard players reset @s ap.animation
kill @s
$execute as @a[tag=in_game,scores={ap.ID=$(ID)},limit=1] run function arenaproject:match/round/check_life
