##########################################################
## Chiamata da arenaproject:tick/main                   ##
## Orologi                                              ##
##########################################################

# Orologi della partita: solo a partita attiva (#match ap.bool, da arenaproject:match/start a arenaproject:match/end/cleanup)
execute if score #match ap.bool matches 1 run function arenaproject:tick/match_stopwatches

# Presentazione della partita sullo stand (prima di arenaproject:match/start, quindi fuori da #match ap.bool)
execute if stopwatch arenaproject:match/intro 0.. run function arenaproject:match/intro/tick with storage arenaproject:stand intro

# Pausa dopo che una partita è stata vinta
# Fuori dal controllo #match ap.bool: arenaproject:match/end/cleanup lo resetta prima che scatti
# Fuochi dell'ultimo round attorno ai vincitori, ogni 10 tick (come in arenaproject:tick/match_stopwatches)
execute if stopwatch arenaproject:match/win_break 0.. as @a[tag=ap.champion] if predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"minecraft:periodic_tick":10}} at @s run function arenaproject:match/fireworks/launch
execute if stopwatch arenaproject:match/win_break 3.. run function arenaproject:match/stand/start

# Stand della vittoria: 7s, poi ritorno in lobby
execute if stopwatch arenaproject:match/stand 0.. run function arenaproject:match/stand/tick
execute if stopwatch arenaproject:match/stand 7.. run function arenaproject:match/end/teleport
