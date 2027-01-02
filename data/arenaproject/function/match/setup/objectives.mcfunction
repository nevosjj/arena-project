##########################################
## Chiamata da arenaproject:lobby/start ##
## La funzione si occupa di settare     ##
## gli score dei giocatori              ##
##########################################

# Inserimento HP giocatori sotto il loro nome
scoreboard objectives setdisplay below_name ap.stat.current_health

## Obiettivi

# Vita (dallo storage della modalità; si parte a vita piena)
execute store result score @a[tag=in_game] ap.stat.max_health run data get storage arenaproject:match_data mode.maxHealth
execute as @a[tag=in_game] run scoreboard players operation @s ap.stat.current_health = @s ap.stat.max_health

# Statistiche (dallo storage della modalità)
execute store result score @a[tag=in_game] ap.stat.attack run data get storage arenaproject:match_data mode.attack
execute store result score @a[tag=in_game] ap.stat.defense run data get storage arenaproject:match_data mode.defense
execute store result score @a[tag=in_game] ap.stat.regeneration_frequency run data get storage arenaproject:match_data mode.regenFrequency

# Combo (inizializzazione)
scoreboard players set @a[tag=in_game] ap.stat.combo 0

## Statistiche post-partita (inizializzazione)
# Danno
scoreboard players set @a[tag=in_game] ap.poststat.melee_inflicted 0
scoreboard players set @a[tag=in_game] ap.poststat.ability_inflicted 0
scoreboard players set @a[tag=in_game] ap.poststat.best_combo 0
scoreboard players set @a[tag=in_game] ap.poststat.summon_damage_inflicted 0
# Difesa
scoreboard players set @a[tag=in_game] ap.poststat.total_damage_received 0
scoreboard players set @a[tag=in_game] ap.poststat.melee_damage_received 0
scoreboard players set @a[tag=in_game] ap.poststat.ability_damage_received 0
scoreboard players set @a[tag=in_game] ap.poststat.damage_halved 0
scoreboard players set @a[tag=in_game] ap.poststat.barrier_absorbed 0
# Cure
scoreboard players set @a[tag=in_game] ap.poststat.instant_heal_received 0
scoreboard players set @a[tag=in_game] ap.poststat.regen_healed 0
scoreboard players set @a[tag=in_game] ap.poststat.regen_lost 0
scoreboard players set @a[tag=in_game] ap.poststat.total_heal_received 0
# XP
scoreboard players set @a[tag=in_game] ap.poststat.total_xp_generated 0
scoreboard players set @a[tag=in_game] ap.poststat.timer_xp_generated 0
scoreboard players set @a[tag=in_game] ap.poststat.melee_xp_generated 0
scoreboard players set @a[tag=in_game] ap.poststat.slice_xp_generated 0
scoreboard players set @a[tag=in_game] ap.poststat.grapple_xp_generated 0
scoreboard players set @a[tag=in_game] ap.poststat.xp_wasted 0
# Obiettivi
scoreboard players set @a[tag=in_game] ap.poststat.powerup_picked 0

# Esperienza (dallo storage della modalità)
# limit = tempo di ottenimento (expTimer)
# gain = ottenimento (expGain)
# melee = ottenimento per colpo corpo a corpo (expMelee)
# combo_hits = colpi consecutivi per il bonus combo (comboXPhits)
# combo_gain = XP del bonus combo (comboXPgain)
# combo_damage = danni extra del colpo che completa la combo (comboDamage)
execute store result score @a[tag=in_game] ap.experience_limit run data get storage arenaproject:match_data mode.expTimer
execute store result score @a[tag=in_game] ap.experience_gain run data get storage arenaproject:match_data mode.expGain
execute store result score @a[tag=in_game] ap.experience_melee run data get storage arenaproject:match_data mode.expMelee
execute store result score @a[tag=in_game] ap.experience_combo_hits run data get storage arenaproject:match_data mode.comboXPhits
execute store result score @a[tag=in_game] ap.experience_combo_gain run data get storage arenaproject:match_data mode.comboXPgain
execute store result score @a[tag=in_game] ap.experience_combo_damage run data get storage arenaproject:match_data mode.comboDamage
scoreboard players set @a[tag=in_game] ap.experience_combo 0
# Livello a 0 esplicito: senza score il controllo del costo (arenaproject:skills/activations/types/offensive) falliva e la prima abilità era gratis
scoreboard players set @a[tag=in_game] ap.experience_level 0