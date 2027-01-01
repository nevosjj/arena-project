##################################################################
## Chiamata da nevlobby:match/call_leave (API on_leave)         ##
## Pacchetto: nevlobby:outbox leave {game, pid} (per ora non    ##
## serve: l'uscito non ha più in_game online)                   ##
## Partita già finita (festeggiamenti): niente. Presentazione,  ##
## selezione, primi cancelli chiusi o nessuno rimasto: partita  ##
## annullata. Dopo, anche nella pausa e a cancelli chiusi dei   ##
## round successivi: se una squadra è senza giocatori online    ##
## l'altra vince a tavolino, se no la partita continua (2v2), e ##
## se l'uscito era l'ultimo vivo della sua squadra il round     ##
## finisce. Con le draft anche l'uscita in selezione sarà       ##
## sconfitta a tavolino                                         ##
##################################################################

# Partita già finita: il risultato è scritto, manca solo il ritorno
execute if stopwatch arenaproject:match/win_break 0.. run return 0
execute if stopwatch arenaproject:match/stand 0.. run return 0

# Presentazione sullo stand (prima della selezione)
execute if stopwatch arenaproject:match/intro 0.. in arenaproject:world run return run function arenaproject:lobby/leave/cancel

# Nessuno rimasto in partita
execute unless entity @a[tag=in_game] in arenaproject:world run return run function arenaproject:lobby/leave/cancel

# Selezione delle abilità e cancelli del primo round (nei round successivi il conto è match/break: non annulla più)
execute if stopwatch arenaproject:match/first_timer 0.. in arenaproject:world run return run function arenaproject:lobby/leave/cancel
execute if stopwatch arenaproject:map/opening 0.. in arenaproject:world run return run function arenaproject:lobby/leave/cancel

# Dopo la selezione: una squadra senza nessuno, vittoria a tavolino dell'altra
execute unless entity @a[tag=in_game,scores={ap.teamID=1}] in arenaproject:world run return run function arenaproject:lobby/leave/forfeit
execute unless entity @a[tag=in_game,scores={ap.teamID=2}] in arenaproject:world run return run function arenaproject:lobby/leave/forfeit

# Tutte e due le squadre hanno ancora qualcuno: si continua
execute in arenaproject:world run function arenaproject:lobby/leave/continue
