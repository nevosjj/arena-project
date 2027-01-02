##########################################################
## Chiamata da arenaproject:recording/transfer/player   ##
## Esecutore: il giocatore                              ##
## Calcola le statistiche "totali" a fine partita       ##
##########################################################

# Danni ricevuti = corpo a corpo + abilità
scoreboard players operation @s ap.poststat.total_damage_received = @s ap.poststat.melee_damage_received
scoreboard players operation @s ap.poststat.total_damage_received += @s ap.poststat.ability_damage_received

# Vita guarita = istantanea + rigenerativa
scoreboard players operation @s ap.poststat.total_heal_received = @s ap.poststat.instant_heal_received
scoreboard players operation @s ap.poststat.total_heal_received += @s ap.poststat.regen_healed

# XP generata = secondi + colpi melee + angurie del Cannone di Meloni + Rampino (nette, senza scarto)
scoreboard players operation @s ap.poststat.total_xp_generated = @s ap.poststat.timer_xp_generated
scoreboard players operation @s ap.poststat.total_xp_generated += @s ap.poststat.melee_xp_generated
scoreboard players operation @s ap.poststat.total_xp_generated += @s ap.poststat.slice_xp_generated
scoreboard players operation @s ap.poststat.total_xp_generated += @s ap.poststat.grapple_xp_generated
