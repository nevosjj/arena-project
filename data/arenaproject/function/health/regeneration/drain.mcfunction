#############################################################
## Chiamata da arenaproject:health/math/incoming_damage    ##
## (melee e abilità, danno > 0, pool > 0)                  ##
## Esecutore: il giocatore colpito                         ##
## Toglie min(pool, regenDrain) dalla pool; quello tolto   ##
## è perso (ap.poststat.regen_lost).                       ##
## Provider: arenaproject:health/regen/drain*              ##
#############################################################

# Statistiche post-partita, PRIMA di ridurre la pool
execute store result score @s ap.poststat.regen_lost run compute entity @s integer arenaproject:health/regen/drain_lost_stat

# Stessa quantità dalla coda delle fonti (arenaproject:health/recap/regen), PRIMA di ridurre la pool
execute store result storage arenaproject:game_memory regen_use.ID int 1 run scoreboard players get @s ap.ID
execute store result storage arenaproject:game_memory regen_use.amount int 1 run compute entity @s integer arenaproject:health/regen/drain
function arenaproject:health/recap/regen/use with storage arenaproject:game_memory regen_use
data remove storage arenaproject:game_memory regen_use

# Riduzione della pool
execute store result score @s ap.stat.regeneration_pool run compute entity @s integer arenaproject:health/regen/drained_pool

# Pool vuota
execute if score @s ap.stat.regeneration_pool matches ..0 run scoreboard players reset @s ap.stat.regeneration_timer
execute if score @s ap.stat.regeneration_pool matches ..0 run scoreboard players reset @s ap.stat.regeneration_pool
