##########################################################
## Chiamata da nevlobby:match/cleanup_loop (API         ##
## cleanup_player, al rientro di chi era in partita)    ##
## Esecutore: il giocatore rientrato                    ##
## Toglie quello che Arena gli ha lasciato (solo lui:   ##
## niente entità, stopwatch, storage). Si può chiamare  ##
## più volte: senza in_game non fa niente               ##
##########################################################

execute unless entity @s[tag=in_game] run return 0

# Inventario, squadra, energia, attributi, stato abilità, tag
function arenaproject:match/end/player

# Effetti della partita
effect clear @s

tag @s remove in_game

# Bossbar della selezione, se la partita c'è ancora (si riassegna senza di lui)
execute if entity @a[tag=in_game] run bossbar set arenaproject:match/timer players @a[tag=in_game]
