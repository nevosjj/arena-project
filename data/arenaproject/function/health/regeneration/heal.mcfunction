###############################################################################
## Chiamata da arenaproject:health/regeneration/tick (timer a 0)             ##
## Esecutore: il giocatore che rigenera                                      ##
## Un impulso: consuma min(pool, regenPulse) dalla pool e cura fino al max.  ##
## Quello che non entra (vita piena) è perso (ap.poststat.regen_lost),       ##
## come la parte tolta dall'Ustione (nel provider healed).                   ##
## Provider: arenaproject:health/regen/*                                     ##
###############################################################################

# Round finito: niente cure
execute if data storage arenaproject:game_memory round{ended:1b} run return fail

# Quantità dell'impulso (step) e cura effettiva (healed)
execute store result storage arenaproject:game_memory regen.step int 1 run compute entity @s integer arenaproject:health/regen/step
execute store result storage arenaproject:game_memory regen.healed int 1 run compute entity @s integer arenaproject:health/regen/healed

# Statistiche post-partita
execute store result score @s ap.poststat.regen_healed run compute entity @s integer arenaproject:health/regen/new_healed_stat
execute store result score @s ap.poststat.regen_lost run compute entity @s integer arenaproject:health/regen/new_lost_stat

# Riepilogo del round: di chi è questa cura
execute store result storage arenaproject:game_memory regen.ID int 1 run scoreboard players get @s ap.ID
function arenaproject:health/recap/regen/pulse with storage arenaproject:game_memory regen

# Cura e consumo della pool
execute store result score @s ap.stat.current_health run compute entity @s integer arenaproject:health/regen/new_health
execute store result score @s ap.stat.regeneration_pool run compute entity @s integer arenaproject:health/regen/new_pool

# Feedback sonoro (solo se ha curato qualcosa)
execute unless data storage arenaproject:game_memory regen{healed:0} at @s run playsound minecraft:block.bubble_column.bubble_pop ui @s ~ ~ ~ 10 2

# Pool vuota
execute if score @s ap.stat.regeneration_pool matches ..0 run scoreboard players reset @s ap.stat.regeneration_timer
execute if score @s ap.stat.regeneration_pool matches ..0 run scoreboard players reset @s ap.stat.regeneration_pool

# Aggiornamento sidebar e actionbar
function arenaproject:match/display/update
function arenaproject:health/auxiliary/actionbar

# Pulizia
data remove storage arenaproject:game_memory regen
