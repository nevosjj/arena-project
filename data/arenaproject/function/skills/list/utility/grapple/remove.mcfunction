####################################################################
## Chiamata da grapple/end || arenaproject:match/round/new ||     ##
## arenaproject:match/end/cleanup || arenaproject:lobby/close     ##
## Esecutore: una parte (gancio, arrivo, nodo o incudine)         ##
## Rimozione senza score fantasma. I pipistrelli prima si slegano ##
## e vanno 1000 blocchi sotto: l'animazione di morte non si vede  ##
####################################################################

scoreboard players reset @s
execute if entity @s[type=bat] run data remove entity @s leash
execute if entity @s[type=bat] at @s run tp @s ~ ~-1000 ~
kill @s
