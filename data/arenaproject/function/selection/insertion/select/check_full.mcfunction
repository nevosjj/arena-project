# Controlla se ha finito di prendere tutte le abilità
execute if score @s ap.counter.selection matches 4.. run function arenaproject:selection/insertion/select/finished

# Se tutti hanno selezionato (ap.temp = quantità di giocatori che hanno selezionato tutte le abilità);
    # e se si è sotto i 55 secondi dell'inizio (su 60 totali, gli altri 5 sono decisi dallo stopwatch arenaproject:match/map_editor/opening)
        # allora forza l'inizio.
execute if stopwatch arenaproject:match/first_timer ..55 if score #match ap.temp = #match ap.player.amount run function arenaproject:match/events/low_timer