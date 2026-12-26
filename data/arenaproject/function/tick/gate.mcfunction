####################################################################
## Chiamata da #minecraft:tick                                    ##
## Il tick di Arena gira solo ad arena occupata, cioè con         ##
## arenaproject:lobby active (messo da arenaproject:lobby/setup,  ##
## tolto da lobby/close), e nella dimensione della partita        ##
## Non si usa #match ap.bool: arenaproject:match/end/cleanup lo   ##
## toglie prima dei festeggiamenti (arenaproject:match/win_break) ##
####################################################################

# Arena libera: niente da fare, salvo l'anteprima di un giustiziamento dal menu admin
# (arenaproject:admin/execution/preview: con l'arena occupata i suoi attori li muove tick/main)
execute unless data storage arenaproject:lobby {active:1b} if data storage arenaproject:admin preview run function arenaproject:admin/execution/tick
execute unless data storage arenaproject:lobby {active:1b} run return 0

execute in arenaproject:world run function arenaproject:tick/main
