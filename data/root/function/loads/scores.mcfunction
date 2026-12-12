# Scoreboards.
tellraw @a [{"text":"[","color":"dark_gray"},{"text":"Scoreboard","color":"#f5ace5","bold":true},\
    {"text":"]","color":"dark_gray","bold":false},{"text":" Scoreboards..","color":"gray"}]

# Temporanee
scoreboard objectives add temp dummy
scoreboard objectives add temp2 dummy
scoreboard objectives add temp3 dummy

# Giocatore
scoreboard objectives add ID dummy
scoreboard objectives add teamID dummy

# Display di lato
scoreboard objectives add game_display dummy [{"text":"Arena Project","color":"#eee094"}]

# Statistiche giocatore
scoreboard objectives add stat.defense dummy
scoreboard objectives add stat.ability_defense dummy
scoreboard objectives add stat.melee_defense dummy
scoreboard objectives add stat.attack dummy
scoreboard objectives add stat.max_health dummy
scoreboard objectives add stat.current_health dummy
scoreboard objectives add stat.combo dummy
scoreboard objectives add stat.regeneration_pool dummy
scoreboard objectives add stat.regeneration_timer dummy
scoreboard objectives add stat.regeneration_frequency dummy
scoreboard objectives add stat.hunger food

# Operazioni vita
scoreboard objectives add incoming_heal dummy
scoreboard objectives add incoming_damage dummy
scoreboard objectives add melee_damage dummy
scoreboard objectives add ability_damage dummy
scoreboard objectives add recent_damage dummy
scoreboard objectives add recent_damage.timer dummy

# Operazioni esperienza
scoreboard objectives add experience_gain dummy
scoreboard objectives add experience_melee dummy
scoreboard objectives add experience_limit dummy
scoreboard objectives add experience_timer dummy
scoreboard objectives add experience_level dummy
scoreboard objectives add experience_cost dummy
scoreboard objectives add experience_combo dummy
scoreboard objectives add experience_combo_hits dummy
scoreboard objectives add experience_combo_gain dummy

# Contatori abilità
scoreboard objectives add counter.offensive dummy
scoreboard objectives add counter.offensive2 dummy
scoreboard objectives add counter.support dummy
scoreboard objectives add counter.support2 dummy
scoreboard objectives add counter.utility dummy
scoreboard objectives add counter.utility2 dummy

# Durata abilità
scoreboard objectives add duration.support dummy
scoreboard objectives add duration.offensive dummy
scoreboard objectives add duration.offensive2 dummy
scoreboard objectives add duration.utility dummy

# Condizioni abilità
scoreboard objectives add condition.utility dummy
scoreboard objectives add condition.offensive dummy
scoreboard objectives add condition.support dummy
scoreboard objectives add condition.ultimate dummy

# Gittata raycast condizioni
scoreboard objectives add condition_range.offensive dummy
scoreboard objectives add condition_range.support dummy
scoreboard objectives add condition_range.utility dummy
scoreboard objectives add condition_range.ultimate dummy

# Cooldown abilità (Quanto ci mette a ricaricarsi in secondi, per settare i timer delle cooldown)
scoreboard objectives add cooldown.offensive dummy
scoreboard objectives add cooldown.utility dummy
scoreboard objectives add cooldown.support dummy
scoreboard objectives add cooldown.ultimate dummy

# Timer abilità delle cooldown (punteggio che effettivamente scorre in basso per la ricarica, dopo essere stata impostata)
scoreboard objectives add cooldown.utility_timer dummy
scoreboard objectives add cooldown.support_timer dummy
scoreboard objectives add cooldown.ultimate_timer dummy

# Antispam abilità
scoreboard objectives add antispam.offensive dummy
scoreboard objectives add antispam.utility dummy
scoreboard objectives add antispam.support dummy
scoreboard objectives add antispam.ultimate dummy

# Antispam abilità (feedback "nessun bersaglio")
scoreboard objectives add antispam_target.offensive dummy
scoreboard objectives add antispam_target.utility dummy
scoreboard objectives add antispam_target.support dummy
scoreboard objectives add antispam_target.ultimate dummy

# Statistiche summon
scoreboard objectives add summon.health dummy
scoreboard objectives add summon.iframes dummy

# Utilità
scoreboard objectives add bool dummy
scoreboard objectives add counter dummy
scoreboard objectives add death dummy
scoreboard objectives add multiplier dummy
scoreboard objectives add sound dummy
scoreboard objectives add range dummy
scoreboard objectives add raycast dummy

# Info partita
scoreboard objectives add player.amount dummy
scoreboard objectives add match.duration dummy
scoreboard objectives add match.seconds dummy
scoreboard objectives add match.minutes dummy
scoreboard objectives add round.seconds dummy
scoreboard objectives add round.minutes dummy
scoreboard objectives add player.hearts dummy

## Statistiche post-partita
# Danno
scoreboard objectives add poststat.melee_inflicted dummy
scoreboard objectives add poststat.ability_inflicted dummy
scoreboard objectives add poststat.best_combo dummy
scoreboard objectives add poststat.summon_damage_inflicted dummy
# Difesa
scoreboard objectives add poststat.total_damage_received dummy
scoreboard objectives add poststat.melee_damage_received dummy
scoreboard objectives add poststat.damage_halved dummy
scoreboard objectives add poststat.ability_damage_received dummy
# Cure
scoreboard objectives add poststat.instant_heal_received dummy
scoreboard objectives add poststat.regen_healed dummy
scoreboard objectives add poststat.regen_lost dummy
scoreboard objectives add poststat.total_heal_received dummy
# XP
scoreboard objectives add poststat.total_xp_generated dummy
scoreboard objectives add poststat.timer_xp_generated dummy
scoreboard objectives add poststat.melee_xp_generated dummy
scoreboard objectives add poststat.xp_wasted dummy
# Obiettivi
scoreboard objectives add poststat.powerup_picked dummy

# Potenziamenti
scoreboard objectives add powerup.anim_timer dummy
scoreboard objectives add powerup.berserk_timer dummy
scoreboard objectives add powerup.melody dummy
scoreboard objectives add powerup.countdown dummy

# Movimento proiettili
scoreboard objectives add motion.x1 dummy
scoreboard objectives add motion.x2 dummy
scoreboard objectives add motion.z1 dummy
scoreboard objectives add motion.z2 dummy
scoreboard objectives add motion.y1 dummy
scoreboard objectives add motion.y2 dummy

# Selezione abilità
scoreboard objectives add selection.nav trigger
scoreboard objectives add counter.selection dummy

# Sensibili alle abilità
scoreboard objectives add freeze_breath.counter dummy
scoreboard objectives add lightning_strike.counter dummy
scoreboard objectives add magnetic_impulse.counter dummy
scoreboard objectives add switch.counter dummy
scoreboard objectives add end_teleport.counter dummy

# Impostazioni del giocatore (arenaproject:lobby/start/prefs)
scoreboard objectives add ap.pref.bar_health dummy
scoreboard objectives add ap.pref.bar_recent dummy
scoreboard objectives add ap.pref.recent_ticks dummy
scoreboard objectives add ap.pref.bar_regen dummy
scoreboard objectives add ap.pref.bar_combo dummy
scoreboard objectives add ap.pref.chat_damage dummy
scoreboard objectives add ap.pref.chat_heal dummy
scoreboard objectives add ap.pref.ult_ready dummy
scoreboard objectives add ap.pref.util_ready dummy
scoreboard objectives add ap.pref.supp_ready dummy
scoreboard objectives add ap.pref.low_health dummy
scoreboard objectives add ap.pref.low_at dummy

# Melodie degli avvisi (arenaproject:melody/*): tick di ognuna, vita bassa già suonata
scoreboard objectives add ap.melody.util dummy
scoreboard objectives add ap.melody.supp dummy
scoreboard objectives add ap.melody.ult dummy
scoreboard objectives add ap.melody.low dummy
scoreboard objectives add ap.melody.low_done dummy

# Animazione
scoreboard objectives add animation dummy

# Impostazioni
scoreboard objectives modify stat.current_health numberformat styled {"color":"#57f727","bold":false}
scoreboard objectives modify stat.current_health displayname {"text":"♥","color":"red","bold":false}