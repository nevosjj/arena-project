## Orologi                                              ##

# Orologi della partita: solo a partita attiva (#match ap.bool, da arenaproject:match/events/start a arenaproject:match/end/cleanup)
execute if score #match ap.bool matches 1 run function arenaproject:root/ticks/match_stopwatches

# Pausa dopo che una partita è stata vinta
# Fuori dal controllo #match ap.bool: arenaproject:match/end/cleanup lo resetta prima che scatti
execute if stopwatch arenaproject:match/win_break 5.. run function arenaproject:match/end/teleport
