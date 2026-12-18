##########################################################
## Chiamata da arenaproject:match/intro/end ||          ##
## arenaproject:match/end/cancel ||                     ##
## arenaproject:lobby/close                             ##
## Ferma la presentazione: text_display, orologio,      ##
## dati, danni e colpi bloccati. Non tocca lo stand     ##
## (lo toglie chi chiama). Si può chiamare più volte    ##
##########################################################

kill @e[type=text_display,tag=ap.intro.text]
stopwatch remove arenaproject:match/intro
data remove storage arenaproject:stand intro
effect clear @a[tag=in_game] resistance
team remove ap.intro
# Fanfara interrotta a metà (presentazione annullata)
scoreboard players reset * ap.melody.intro
