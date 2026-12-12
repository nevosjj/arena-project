######################################################
## Chiamata da match:end/win ||                     ##
## admin:main/cancel_match                          ##
## Esecutore: qualsiasi, una sola volta per partita ##
## Dopo vincitore, registrazione e cleanup di       ##
## ogni giocatore: azzera tutti gli score di Arena  ##
## (stessa lista di root:loads/scores).             ##
## Non tocca gli objective degli altri pack         ##
## (nevlobby.*)                                     ##
######################################################

# Temporanee
scoreboard players reset * temp
scoreboard players reset * temp2
scoreboard players reset * temp3

# Giocatore
scoreboard players reset * ID
scoreboard players reset * teamID

# Display di lato
scoreboard players reset * game_display

# Statistiche giocatore
scoreboard players reset * stat.defense
scoreboard players reset * stat.ability_defense
scoreboard players reset * stat.melee_defense
scoreboard players reset * stat.attack
scoreboard players reset * stat.max_health
scoreboard players reset * stat.current_health
scoreboard players reset * stat.combo
scoreboard players reset * stat.regeneration_pool
scoreboard players reset * stat.regeneration_timer
scoreboard players reset * stat.regeneration_frequency
scoreboard players reset * stat.hunger

# Operazioni vita
scoreboard players reset * incoming_heal
scoreboard players reset * incoming_damage
scoreboard players reset * melee_damage
scoreboard players reset * ability_damage
scoreboard players reset * recent_damage
scoreboard players reset * recent_damage.timer

# Operazioni esperienza
scoreboard players reset * experience_gain
scoreboard players reset * experience_melee
scoreboard players reset * experience_limit
scoreboard players reset * experience_timer
scoreboard players reset * experience_level
scoreboard players reset * experience_cost
scoreboard players reset * experience_combo
scoreboard players reset * experience_combo_hits
scoreboard players reset * experience_combo_gain

# Contatori abilità
scoreboard players reset * counter.offensive
scoreboard players reset * counter.offensive2
scoreboard players reset * counter.support
scoreboard players reset * counter.support2
scoreboard players reset * counter.utility
scoreboard players reset * counter.utility2

# Durata abilità
scoreboard players reset * duration.support
scoreboard players reset * duration.offensive
scoreboard players reset * duration.offensive2
scoreboard players reset * duration.utility

# Condizioni abilità
scoreboard players reset * condition.utility
scoreboard players reset * condition.offensive
scoreboard players reset * condition.support
scoreboard players reset * condition.ultimate

# Gittata raycast condizioni
scoreboard players reset * condition_range.offensive
scoreboard players reset * condition_range.support
scoreboard players reset * condition_range.utility
scoreboard players reset * condition_range.ultimate

# Cooldown abilità
scoreboard players reset * cooldown.offensive
scoreboard players reset * cooldown.utility
scoreboard players reset * cooldown.support
scoreboard players reset * cooldown.ultimate

# Timer delle cooldown
scoreboard players reset * cooldown.utility_timer
scoreboard players reset * cooldown.support_timer
scoreboard players reset * cooldown.ultimate_timer

# Antispam abilità
scoreboard players reset * antispam.offensive
scoreboard players reset * antispam.utility
scoreboard players reset * antispam.support
scoreboard players reset * antispam.ultimate

# Antispam abilità (feedback "nessun bersaglio")
scoreboard players reset * antispam_target.offensive
scoreboard players reset * antispam_target.utility
scoreboard players reset * antispam_target.support
scoreboard players reset * antispam_target.ultimate

# Statistiche summon
scoreboard players reset * summon.health
scoreboard players reset * summon.iframes

# Utilità
scoreboard players reset * bool
scoreboard players reset * counter
scoreboard players reset * death
scoreboard players reset * multiplier
scoreboard players reset * sound
scoreboard players reset * range
scoreboard players reset * raycast

# Info partita
scoreboard players reset * player.amount
scoreboard players reset * match.duration
scoreboard players reset * match.seconds
scoreboard players reset * match.minutes
scoreboard players reset * round.seconds
scoreboard players reset * round.minutes
scoreboard players reset * player.hearts

## Statistiche post-partita
# Danno
scoreboard players reset * poststat.melee_inflicted
scoreboard players reset * poststat.ability_inflicted
scoreboard players reset * poststat.best_combo
scoreboard players reset * poststat.summon_damage_inflicted
# Difesa
scoreboard players reset * poststat.total_damage_received
scoreboard players reset * poststat.melee_damage_received
scoreboard players reset * poststat.damage_halved
scoreboard players reset * poststat.ability_damage_received
# Cure
scoreboard players reset * poststat.instant_heal_received
scoreboard players reset * poststat.regen_healed
scoreboard players reset * poststat.regen_lost
scoreboard players reset * poststat.total_heal_received
# XP
scoreboard players reset * poststat.total_xp_generated
scoreboard players reset * poststat.timer_xp_generated
scoreboard players reset * poststat.melee_xp_generated
scoreboard players reset * poststat.xp_wasted
# Obiettivi
scoreboard players reset * poststat.powerup_picked

# Potenziamenti
scoreboard players reset * powerup.anim_timer
scoreboard players reset * powerup.berserk_timer
scoreboard players reset * powerup.melody
scoreboard players reset * powerup.countdown

# Movimento proiettili
scoreboard players reset * motion.x1
scoreboard players reset * motion.x2
scoreboard players reset * motion.z1
scoreboard players reset * motion.z2
scoreboard players reset * motion.y1
scoreboard players reset * motion.y2

# Selezione abilità
scoreboard players reset * selection.nav
scoreboard players reset * counter.selection

# Sensibili alle abilità
scoreboard players reset * freeze_breath.counter
scoreboard players reset * lightning_strike.counter
scoreboard players reset * magnetic_impulse.counter
scoreboard players reset * switch.counter
scoreboard players reset * end_teleport.counter

# Impostazioni del giocatore
scoreboard players reset * ap.pref.bar_health
scoreboard players reset * ap.pref.bar_recent
scoreboard players reset * ap.pref.recent_ticks
scoreboard players reset * ap.pref.bar_regen
scoreboard players reset * ap.pref.bar_combo
scoreboard players reset * ap.pref.chat_damage
scoreboard players reset * ap.pref.chat_heal
scoreboard players reset * ap.pref.ult_ready
scoreboard players reset * ap.pref.util_ready
scoreboard players reset * ap.pref.supp_ready
scoreboard players reset * ap.pref.low_health
scoreboard players reset * ap.pref.low_at

# Melodie degli avvisi
scoreboard players reset * ap.melody.util
scoreboard players reset * ap.melody.supp
scoreboard players reset * ap.melody.ult
scoreboard players reset * ap.melody.low
scoreboard players reset * ap.melody.low_done

# Animazione
scoreboard players reset * animation
