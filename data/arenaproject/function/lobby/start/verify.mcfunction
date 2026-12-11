##########################################################
## Chiamata da arenaproject:lobby/start                 ##
## Legge: nevlobby:outbox request (players)             ##
## Dà in_game ai giocatori nevlobby.handoff con il pid  ##
## nel pacchetto. Riesce (return 1) solo se tutti i     ##
## nevlobby.handoff sono nel pacchetto e il pacchetto   ##
## non ha più giocatori di quelli presenti              ##
##########################################################

# Almeno un giocatore
execute unless data storage nevlobby:outbox request.players[0] run return fail

# Controllo del pid, uno per uno (senza score il pid vale 0, che non esiste: i pid partono da 1)
execute as @a[tag=nevlobby.handoff] run function arenaproject:lobby/start/pid

# Qualcuno con il tag non è nel pacchetto
execute if entity @a[tag=nevlobby.handoff,tag=!in_game] run return fail

# Qualcuno nel pacchetto non è presente
execute store result storage arenaproject:lobby temp.count int 1 if entity @a[tag=nevlobby.handoff,tag=in_game]
return run function arenaproject:lobby/start/count with storage arenaproject:lobby temp
