##########################################################
## Chiamata da nevlobby:match/cleanup_loop (API         ##
## cleanup_player, al rientro di chi era in partita)    ##
## Esecutore: il giocatore rientrato                    ##
## Toglie quello che Arena gli ha lasciato (solo lui:   ##
## niente entità, stopwatch, storage). Si può chiamare  ##
## più volte: senza in_game toglie solo i tag dello     ##
## stand (ap.finalist, ap.champion, ap.spectator)       ##
##########################################################

# Tag dello stand: restano anche senza in_game (dopo la vittoria o da spettatore)
tag @s remove ap.finalist
tag @s remove ap.champion
tag @s remove ap.spectator

execute unless entity @s[tag=in_game] run return 0

# Inventario, squadra, energia, attributi, stato abilità, tag
function arenaproject:match/end/player
# Tag con l'ID degli altri giocatori (ID da 1 a 4: al massimo 4 in partita, 2v2)
function arenaproject:match/clean/id_tags {ID:1}
function arenaproject:match/clean/id_tags {ID:2}
function arenaproject:match/clean/id_tags {ID:3}
function arenaproject:match/clean/id_tags {ID:4}

# Effetti della partita
effect clear @s

tag @s remove in_game

# Bossbar della selezione, se la partita c'è ancora (si riassegna senza di lui)
execute if entity @a[tag=in_game] run bossbar set arenaproject:match/timer players @a[tag=in_game]
