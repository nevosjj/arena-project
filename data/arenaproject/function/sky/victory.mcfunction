##############################################################
## Chiamata da arenaproject:sky/last_hit (ultimo colpo),    ##
## arenaproject:match/end/win (vittoria senza ultimo colpo: ##
## a tavolino, comandi admin)                               ##
## Lampo, poi il cielo diventa dorato in 3 secondi e resta  ##
## così fino al ritorno in lobby. Una volta sola a partita  ##
##############################################################

execute if data storage arenaproject:sky victory run return 0
data modify storage arenaproject:sky victory set value 1b

# Da qui l'overtime non muove più il cielo
data remove storage arenaproject:sky red

time of arenaproject:sky set 5000000
time of arenaproject:sky rate 1
time of arenaproject:sky resume
