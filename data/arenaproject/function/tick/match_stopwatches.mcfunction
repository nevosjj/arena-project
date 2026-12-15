###############################################################################
## Chiamata da arenaproject:tick/stopwatches (solo se #match ap.bool vale 1) ##
## Orologi che esistono solo durante una partita.                            ##
###############################################################################

# Suono di selezione
execute if stopwatch arenaproject:match/sound 1.. run function arenaproject:match/round/sound

# Pausa tra un round e l'altro
execute if stopwatch arenaproject:match/break 10.. run function arenaproject:match/round/end_selection

# Primo timer di selezione (55 qui, poi altri 5 di apertura, totale 60)
execute if stopwatch arenaproject:match/first_timer 55.. run function arenaproject:match/round/low_timer

# Apertura cancelli
execute if stopwatch arenaproject:map/opening 5.. run function arenaproject:match/round/end_selection

# Check overtime DINAMICO
execute if stopwatch arenaproject:match/overtime 0.. run function arenaproject:match/overtime/check with storage arenaproject:match_data/1v1 list.1v1

# Potenziamenti: attesa -> anteprima (powerupWarning) -> in campo (5s) -> attesa
execute if stopwatch arenaproject:powerup/cycle 0.. run function arenaproject:powerup/logic/cycle with storage arenaproject:match_data/1v1 list.1v1
execute if stopwatch arenaproject:powerup/incoming 0.. run function arenaproject:powerup/logic/preview with storage arenaproject:match_data/1v1 list.1v1
execute if stopwatch arenaproject:powerup/life 5.. run function arenaproject:powerup/logic/despawn

# Festeggiamenti: un fuoco d'artificio ogni 10 tick attorno a ogni vincitore del round
execute if stopwatch arenaproject:match/round_break 0.. as @a[tag=round.winner] if predicate {"type":"minecraft:entity_properties","entity":"this","predicate":{"minecraft:periodic_tick":10}} at @s run function arenaproject:match/fireworks/launch

# Pausa dopo che un round è finito al seguito della morte di qualcuno
# Dopo crea un nuovo round, se disponibile
execute if stopwatch arenaproject:match/round_break 5.. run function arenaproject:match/round/new with storage arenaproject:game_memory roundbreakTemp
