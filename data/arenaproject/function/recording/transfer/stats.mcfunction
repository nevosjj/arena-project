##########################################################
## Chiamata da arenaproject:recording/transfer/player   ##
## Esecutore: il giocatore                              ##
## Copia gli score poststat.* nel suo record            ##
## (stesso nome, senza "poststat.")                     ##
##########################################################

# Danno
execute store result storage arenaproject:match_recorder player.stats.melee_inflicted int 1.0 run scoreboard players get @s ap.poststat.melee_inflicted
execute store result storage arenaproject:match_recorder player.stats.best_combo int 1.0 run scoreboard players get @s ap.poststat.best_combo
execute store result storage arenaproject:match_recorder player.stats.ability_inflicted int 1.0 run scoreboard players get @s ap.poststat.ability_inflicted
execute store result storage arenaproject:match_recorder player.stats.summon_damage_inflicted int 1.0 run scoreboard players get @s ap.poststat.summon_damage_inflicted

# Difesa
execute store result storage arenaproject:match_recorder player.stats.melee_damage_received int 1.0 run scoreboard players get @s ap.poststat.melee_damage_received
execute store result storage arenaproject:match_recorder player.stats.ability_damage_received int 1.0 run scoreboard players get @s ap.poststat.ability_damage_received
execute store result storage arenaproject:match_recorder player.stats.total_damage_received int 1.0 run scoreboard players get @s ap.poststat.total_damage_received
execute store result storage arenaproject:match_recorder player.stats.damage_halved int 1.0 run scoreboard players get @s ap.poststat.damage_halved
execute store result storage arenaproject:match_recorder player.stats.barrier_absorbed int 1.0 run scoreboard players get @s ap.poststat.barrier_absorbed

# Guarigione
execute store result storage arenaproject:match_recorder player.stats.instant_heal_received int 1.0 run scoreboard players get @s ap.poststat.instant_heal_received
execute store result storage arenaproject:match_recorder player.stats.regen_healed int 1.0 run scoreboard players get @s ap.poststat.regen_healed
execute store result storage arenaproject:match_recorder player.stats.regen_lost int 1.0 run scoreboard players get @s ap.poststat.regen_lost
execute store result storage arenaproject:match_recorder player.stats.total_heal_received int 1.0 run scoreboard players get @s ap.poststat.total_heal_received

# Esperienza
execute store result storage arenaproject:match_recorder player.stats.total_xp_generated int 1.0 run scoreboard players get @s ap.poststat.total_xp_generated
execute store result storage arenaproject:match_recorder player.stats.timer_xp_generated int 1.0 run scoreboard players get @s ap.poststat.timer_xp_generated
execute store result storage arenaproject:match_recorder player.stats.melee_xp_generated int 1.0 run scoreboard players get @s ap.poststat.melee_xp_generated
execute store result storage arenaproject:match_recorder player.stats.xp_wasted int 1.0 run scoreboard players get @s ap.poststat.xp_wasted

# Obiettivi
execute store result storage arenaproject:match_recorder player.stats.powerup_picked int 1.0 run scoreboard players get @s ap.poststat.powerup_picked
