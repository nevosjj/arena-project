######################################################
## Chiamata dal tick di un giustiziamento           ##
## Esecutore: un suo attore (mannequin o marker)    ##
## Tick di vita: data.t + 1, anche in ap.animation. ##
## Il conto sta nei data: match/end/reset_scores    ##
## cancella i punteggi, i data restano              ##
######################################################

execute store result score @s ap.animation run data get entity @s data.t
scoreboard players add @s ap.animation 1
execute store result entity @s data.t int 1 run scoreboard players get @s ap.animation
