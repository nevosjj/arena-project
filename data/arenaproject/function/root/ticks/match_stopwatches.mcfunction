#####################################################################################
## Chiamata da arenaproject:root/ticks/stopwatches (solo se #match ap.bool vale 1) ##
## Orologi che esistono solo durante una partita.                                  ##
#####################################################################################

# Suono di selezione
execute if stopwatch arenaproject:match/sound 1.. run function arenaproject:match/events/sound

# Pausa tra un round e l'altro
execute if stopwatch arenaproject:match/break 10.. run function arenaproject:match/events/end_selection

# Primo timer di selezione (55 qui, poi altri 5 di apertura, totale 60)
execute if stopwatch arenaproject:match/first_timer 55.. run function arenaproject:match/events/low_timer

# Apertura cancelli
execute if stopwatch arenaproject:match/map_editor/opening 5.. run function arenaproject:match/events/end_selection

# Check overtime DINAMICO
execute if stopwatch arenaproject:match/overtime 0.. run function arenaproject:match/events/overtime/check with storage arenaproject:match_data/1v1 list.1v1

# Potenziamenti: attesa -> anteprima (powerupWarning) -> in campo (5s) -> attesa
execute if stopwatch arenaproject:match/powerup/cycle 0.. run function arenaproject:match/events/powerup/logic/cycle with storage arenaproject:match_data/1v1 list.1v1
execute if stopwatch arenaproject:match/powerup/incoming 0.. run function arenaproject:match/events/powerup/logic/preview with storage arenaproject:match_data/1v1 list.1v1
execute if stopwatch arenaproject:match/powerup/life 5.. run function arenaproject:match/events/powerup/logic/despawn

# Pausa dopo che un round è finito al seguito della morte di qualcuno
# Dopo crea un nuovo round, se disponibile
execute if stopwatch arenaproject:match/round_break 3.. run function arenaproject:match/events/new_round with storage arenaproject:game_memory roundbreakTemp
