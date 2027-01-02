# Scoreboards.
tellraw @a [{"text":" │ ├─ ","color":"dark_gray"},{"text":"[","color":"dark_gray"},{"text":"Scoreboard","color":"#f5ace5","bold":false},\
    {"text":"]","color":"dark_gray","bold":false},{"text":" Scoreboards..","color":"gray"}]

# Temporanee
scoreboard objectives add ap.temp dummy
scoreboard objectives add ap.temp2 dummy
scoreboard objectives add ap.temp3 dummy

# Giocatore
scoreboard objectives add ap.ID dummy
scoreboard objectives add ap.teamID dummy

# Display di lato
scoreboard objectives add ap.game_display dummy [{"text":"ᴀʀᴇɴᴀ ᴘʀᴏᴊᴇᴄᴛ","color":"#d8bb19","bold":true}]

# Statistiche giocatore
scoreboard objectives add ap.stat.defense dummy
scoreboard objectives add ap.stat.ability_defense dummy
scoreboard objectives add ap.stat.melee_defense dummy
scoreboard objectives add ap.stat.attack dummy
scoreboard objectives add ap.stat.max_health dummy
scoreboard objectives add ap.stat.current_health dummy
scoreboard objectives add ap.stat.combo dummy
scoreboard objectives add ap.stat.regeneration_pool dummy
scoreboard objectives add ap.stat.regeneration_timer dummy
scoreboard objectives add ap.stat.regeneration_frequency dummy
scoreboard objectives add ap.stat.barrier dummy
scoreboard objectives add ap.stat.barrier_max dummy
scoreboard objectives add ap.stat.hunger food

# Operazioni vita
scoreboard objectives add ap.incoming_heal dummy
scoreboard objectives add ap.incoming_damage dummy
scoreboard objectives add ap.melee_damage dummy
scoreboard objectives add ap.ability_damage dummy
scoreboard objectives add ap.recent_damage dummy
scoreboard objectives add ap.recent_damage.timer dummy
# Tick in cui altri colpi di spada non contano (arenaproject:health/auxiliary/attack_hurt)
scoreboard objectives add ap.sword.iframes dummy

# Operazioni esperienza
scoreboard objectives add ap.experience_gain dummy
scoreboard objectives add ap.experience_melee dummy
scoreboard objectives add ap.experience_limit dummy
scoreboard objectives add ap.experience_timer dummy
scoreboard objectives add ap.experience_level dummy
scoreboard objectives add ap.experience_cost dummy
scoreboard objectives add ap.experience_combo dummy
scoreboard objectives add ap.experience_combo_hits dummy
scoreboard objectives add ap.experience_combo_gain dummy
scoreboard objectives add ap.experience_combo_damage dummy

# Contatori abilità
scoreboard objectives add ap.counter.offensive dummy
scoreboard objectives add ap.counter.support dummy
scoreboard objectives add ap.counter.support2 dummy
scoreboard objectives add ap.counter.utility dummy
scoreboard objectives add ap.counter.utility2 dummy
scoreboard objectives add ap.counter.ultimate dummy
scoreboard objectives add ap.counter.ultimate2 dummy

# Durata abilità
scoreboard objectives add ap.duration.support dummy
scoreboard objectives add ap.duration.offensive dummy
scoreboard objectives add ap.duration.utility dummy

# Condizioni abilità
scoreboard objectives add ap.condition.utility dummy
scoreboard objectives add ap.condition.offensive dummy
scoreboard objectives add ap.condition.support dummy
scoreboard objectives add ap.condition.ultimate dummy

# Gittata raycast condizioni
scoreboard objectives add ap.condition_range.offensive dummy
scoreboard objectives add ap.condition_range.support dummy
scoreboard objectives add ap.condition_range.utility dummy
scoreboard objectives add ap.condition_range.ultimate dummy
# Anteprima dell'aggancio (arenaproject:skills/auxiliary/range_preview/show)
scoreboard objectives add ap.preview.phase dummy
scoreboard objectives add ap.preview.dot dummy
scoreboard objectives add ap.preview.target dummy
scoreboard objectives add ap.preview.lock dummy
scoreboard objectives add ap.preview.memory dummy
scoreboard objectives add ap.preview.spin dummy

# Cooldown abilità (Quanto ci mette a ricaricarsi in secondi, per settare i timer delle cooldown)
scoreboard objectives add ap.cooldown.offensive dummy
scoreboard objectives add ap.cooldown.utility dummy
scoreboard objectives add ap.cooldown.support dummy
scoreboard objectives add ap.cooldown.ultimate dummy

# Timer abilità delle cooldown (punteggio che effettivamente scorre in basso per la ricarica, dopo essere stata impostata)
scoreboard objectives add ap.cooldown.utility_timer dummy
scoreboard objectives add ap.cooldown.support_timer dummy
scoreboard objectives add ap.cooldown.ultimate_timer dummy

# Antispam abilità
scoreboard objectives add ap.antispam.offensive dummy
scoreboard objectives add ap.antispam.utility dummy
scoreboard objectives add ap.antispam.support dummy
scoreboard objectives add ap.antispam.ultimate dummy

# Antispam abilità (feedback "nessun bersaglio")
scoreboard objectives add ap.antispam_target.offensive dummy
scoreboard objectives add ap.antispam_target.utility dummy
scoreboard objectives add ap.antispam_target.support dummy
scoreboard objectives add ap.antispam_target.ultimate dummy

# Statistiche summon
scoreboard objectives add ap.summon.health dummy
scoreboard objectives add ap.summon.iframes dummy
# Evocazioni con più parti da tenere insieme (Ragno madre: hitbox e ragno) e bersaglio (ap.ID)
scoreboard objectives add ap.summon.link dummy
scoreboard objectives add ap.target dummy

# Utilità
scoreboard objectives add ap.bool dummy
scoreboard objectives add ap.counter dummy
scoreboard objectives add ap.deaths deathCount
scoreboard objectives add ap.multiplier dummy
scoreboard objectives add ap.sound dummy
scoreboard objectives add ap.range dummy
scoreboard objectives add ap.raycast dummy
scoreboard objectives add ap.anticamp dummy

# Info partita
scoreboard objectives add ap.player.amount dummy
scoreboard objectives add ap.match.seconds dummy
scoreboard objectives add ap.match.minutes dummy
scoreboard objectives add ap.round.seconds dummy
scoreboard objectives add ap.round.minutes dummy
scoreboard objectives add ap.player.hearts dummy
scoreboard objectives add ap.round.wins dummy

## Statistiche post-partita
# Danno
scoreboard objectives add ap.poststat.melee_inflicted dummy
scoreboard objectives add ap.poststat.ability_inflicted dummy
scoreboard objectives add ap.poststat.best_combo dummy
scoreboard objectives add ap.poststat.summon_damage_inflicted dummy
# Difesa
scoreboard objectives add ap.poststat.total_damage_received dummy
scoreboard objectives add ap.poststat.melee_damage_received dummy
scoreboard objectives add ap.poststat.damage_halved dummy
scoreboard objectives add ap.poststat.barrier_absorbed dummy
scoreboard objectives add ap.poststat.ability_damage_received dummy
# Cure
scoreboard objectives add ap.poststat.instant_heal_received dummy
scoreboard objectives add ap.poststat.regen_healed dummy
scoreboard objectives add ap.poststat.regen_lost dummy
scoreboard objectives add ap.poststat.total_heal_received dummy
# XP
scoreboard objectives add ap.poststat.total_xp_generated dummy
scoreboard objectives add ap.poststat.timer_xp_generated dummy
scoreboard objectives add ap.poststat.melee_xp_generated dummy
scoreboard objectives add ap.poststat.slice_xp_generated dummy
scoreboard objectives add ap.poststat.grapple_xp_generated dummy
scoreboard objectives add ap.poststat.xp_wasted dummy
# Obiettivi
scoreboard objectives add ap.poststat.powerup_picked dummy

# Potenziamenti
scoreboard objectives add ap.powerup.anim_timer dummy
scoreboard objectives add ap.powerup.berserk_timer dummy
scoreboard objectives add ap.powerup.ice_timer dummy
scoreboard objectives add ap.powerup.ring dummy
scoreboard objectives add ap.powerup.melody dummy
scoreboard objectives add ap.powerup.countdown dummy

# Movimento proiettili
scoreboard objectives add ap.motion.x1 dummy
scoreboard objectives add ap.motion.x2 dummy
scoreboard objectives add ap.motion.z1 dummy
scoreboard objectives add ap.motion.z2 dummy
scoreboard objectives add ap.motion.y1 dummy
scoreboard objectives add ap.motion.y2 dummy

# Selezione abilità
scoreboard objectives add ap.selection.nav trigger
scoreboard objectives add ap.counter.selection dummy

# Sensibili alle abilità
scoreboard objectives add ap.freeze_breath.counter dummy
# Ustione (Respiro ustionante): tick rimasti, percentuale di cure in meno
scoreboard objectives add ap.burning_breath.time dummy
scoreboard objectives add ap.burning_breath.cut dummy
# Canzone del Potere, bonus XP: tick rimasti, percentuale di generazione passiva più veloce, XP in più da ogni fonte
scoreboard objectives add ap.power_song.time dummy
scoreboard objectives add ap.power_song.speed dummy
scoreboard objectives add ap.power_song.bonus dummy
scoreboard objectives add ap.end_teleport.counter dummy
scoreboard objectives add ap.squid_ink.hits dummy
scoreboard objectives add ap.portal.hold dummy
scoreboard objectives add ap.grapple.hold dummy
scoreboard objectives add ap.grapple.presses dummy
scoreboard objectives add ap.grapple.still dummy
scoreboard objectives add ap.grapple.boost dummy
# Spinta ai giocatori (arenaproject:skills/auxiliary/impulse/*)
scoreboard objectives add ap.impulse.left dummy
scoreboard objectives add ap.impulse.up dummy
scoreboard objectives add ap.impulse.forward dummy
scoreboard objectives add ap.impulse.on dummy
scoreboard objectives add ap.cactus.time dummy
scoreboard objectives add ap.cactus.spines dummy
scoreboard objectives add ap.cactus.pulse dummy
scoreboard objectives add ap.cactus.hold dummy

# Abilità a carica (arenaproject:skills/auxiliary/charging/*): cariche, tasto premuto, tick alla prossima
scoreboard objectives add ap.charging.amount dummy
scoreboard objectives add ap.charging.hold dummy
scoreboard objectives add ap.charging.timer dummy

# Effetti comuni (arenaproject:effects/*): tick rimasti
scoreboard objectives add ap.effect.immobilized dummy
scoreboard objectives add ap.effect.stunned dummy
scoreboard objectives add ap.effect.barrier dummy
scoreboard objectives add ap.effect.poisoned dummy
scoreboard objectives add ap.effect.slowed dummy
# Veleno: ap.ID di chi avvelena
scoreboard objectives add ap.effect.poison_source dummy
scoreboard objectives add ap.effect.poison_next dummy
# Debolezza: somma delle percentuali, tick rimasti, tick alla prossima scadenza
scoreboard objectives add ap.effect.weakness dummy
scoreboard objectives add ap.effect.weakened dummy
scoreboard objectives add ap.effect.weakness_next dummy

# Disarmo: tick al ritorno automatico (effetto), tick a quando si può raccogliere, secondi scritti sopra la spada
scoreboard objectives add ap.effect.disarmed dummy
scoreboard objectives add ap.disarm.lock dummy
scoreboard objectives add ap.disarm.shown dummy

# Impostazioni del giocatore (arenaproject:lobby/start/prefs)
scoreboard objectives add ap.pref.bar_health dummy
scoreboard objectives add ap.pref.bar_recent dummy
scoreboard objectives add ap.pref.recent_ticks dummy
scoreboard objectives add ap.pref.bar_regen dummy
scoreboard objectives add ap.pref.bar_combo dummy
scoreboard objectives add ap.pref.bar_barrier dummy
scoreboard objectives add ap.pref.bar_effects dummy
scoreboard objectives add ap.pref.bar_cooldowns dummy
scoreboard objectives add ap.pref.chat_damage dummy
scoreboard objectives add ap.pref.chat_heal dummy
scoreboard objectives add ap.pref.ult_ready dummy
scoreboard objectives add ap.pref.util_ready dummy
scoreboard objectives add ap.pref.supp_ready dummy
scoreboard objectives add ap.pref.low_health dummy
scoreboard objectives add ap.pref.low_at dummy

# Melodie degli avvisi (arenaproject:melody/*): tick di ognuna, vita bassa già suonata, rinascita
scoreboard objectives add ap.melody.util dummy
scoreboard objectives add ap.melody.fangs dummy
scoreboard objectives add ap.melody.song dummy
scoreboard objectives add ap.melody.song_end dummy
scoreboard objectives add ap.melody.supp dummy
scoreboard objectives add ap.melody.ult dummy
scoreboard objectives add ap.melody.low dummy
scoreboard objectives add ap.melody.low_done dummy
scoreboard objectives add ap.melody.rebirth dummy
scoreboard objectives add ap.melody.phoenix dummy
scoreboard objectives add ap.melody.intro dummy

# Animazione
scoreboard objectives add ap.animation dummy
# Morte: ap.ID di chi uccide (arenaproject:health/deaths/killer)
scoreboard objectives add ap.killer dummy

# Impostazioni
scoreboard objectives modify ap.stat.current_health numberformat styled {"color":"#57f727","bold":false}
scoreboard objectives modify ap.stat.current_health displayname {"text":"♥","color":"red","bold":false}