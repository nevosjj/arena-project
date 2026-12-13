## Orologi                                              ##

# Orologi della partita: solo a partita attiva (#match ap.bool, da match:events/start a match:end/cleanup)
execute if score #match ap.bool matches 1 run function root:ticks/match_stopwatches

# Pausa dopo che una partita è stata vinta
# Fuori dal controllo #match ap.bool: match:end/cleanup lo resetta prima che scatti
execute if stopwatch match:win_break 5.. run function match:end/teleport
