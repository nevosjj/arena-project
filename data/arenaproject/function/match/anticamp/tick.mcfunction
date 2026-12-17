###############################################################
## Chiamata da arenaproject:tick/main (ogni tick, a round in ##
## corso, per chi è vivo)                                    ##
## Esecutore: un giocatore in combattimento                  ##
## Macro: arenaproject:match_data mode (campTime)            ##
## Conta in ap.anticamp i tick senza colpi dati o ricevuti.  ##
## A campTime il giocatore si illumina, finché non torna a   ##
## combattere (match/anticamp/reset)                         ##
###############################################################

# Già visibile
execute if entity @s[tag=anticamp.visible] run return 0

scoreboard players add @s ap.anticamp 1
$execute unless score @s ap.anticamp matches $(campTime).. run return 0

# Contorno del colore della squadra (in_game: rosso), anche attraverso i muri
tag @s add anticamp.visible
effect give @s minecraft:glowing infinite 0 true

# Feedback, solo per lui
tellraw @s [\
    {"atlas":"minecraft:gui","sprite":"mob_effect/glowing"},\
    {"text":" > ","color":"dark_gray","bold":false},\
    {"text":"Non combatti da troppo tempo, e ora sei ","color":"gray","bold":false},\
    {"text":"visibile","color":"red","bold":true},\
    {"text":".","color":"gray","bold":false}]

