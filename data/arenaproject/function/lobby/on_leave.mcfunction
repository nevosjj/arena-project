##########################################################
## Chiamata da nevlobby:match/call_leave (API on_leave) ##
## Pacchetto: nevlobby:outbox leave {game, pid} (per    ##
## ora non serve: l'uscito non ha più in_game online)   ##
## Partita già finita (festeggiamenti): niente.         ##
## Selezione in corso (prima dei cancelli) o nessuno    ##
## rimasto: partita annullata. Altrimenti chi resta     ##
## vince a tavolino (1v1). Con le draft anche l'uscita  ##
## in selezione sarà sconfitta a tavolino; con i team   ##
## si vincerà quando un team resta senza giocatori      ##
##########################################################

# Partita già finita: il risultato è scritto, manca solo il ritorno
execute if stopwatch arenaproject:match/win_break 0.. run return 0
execute if stopwatch arenaproject:match/stand 0.. run return 0

# Presentazione sullo stand (prima della selezione)
execute if stopwatch arenaproject:match/intro 0.. run return run function arenaproject:lobby/leave/cancel

# Nessuno rimasto in partita
execute unless entity @a[tag=in_game] run return run function arenaproject:lobby/leave/cancel

# Selezione delle abilità (anche il conto dei cancelli)
execute if stopwatch arenaproject:match/first_timer 0.. run return run function arenaproject:lobby/leave/cancel
execute if stopwatch arenaproject:map/opening 0.. run return run function arenaproject:lobby/leave/cancel
execute if stopwatch arenaproject:match/break 0.. run return run function arenaproject:lobby/leave/cancel

# Dopo la selezione: vittoria a tavolino
function arenaproject:lobby/leave/forfeit
