######################################################
## Chiamata da arenaproject:match/end/win ||        ##
## arenaproject:admin/main/cancel_match             ##
## Esecutore: qualsiasi, una sola volta per partita ##
## Dopo vincitore, registrazione e cleanup di       ##
## ogni giocatore: azzera tutti gli score di Arena  ##
## (stessa lista di arenaproject:load/scores).      ##
## Non tocca gli objective degli altri pack         ##
## (nevlobby.*)                                     ##
######################################################

# Temporanee
scoreboard players reset * ap.temp
scoreboard players reset * ap.temp2
scoreboard players reset * ap.temp3

# Giocatore
scoreboard players reset * ap.ID
scoreboard players reset * ap.teamID

# Display di lato
scoreboard players reset * ap.game_display

# Statistiche giocatore
scoreboard players reset * ap.stat.defense
scoreboard players reset * ap.stat.ability_defense
scoreboard players reset * ap.stat.melee_defense
scoreboard players reset * ap.stat.attack
scoreboard players reset * ap.stat.max_health
scoreboard players reset * ap.stat.current_health
scoreboard players reset * ap.stat.combo
scoreboard players reset * ap.stat.regeneration_pool
scoreboard players reset * ap.stat.regeneration_timer
scoreboard players reset * ap.stat.regeneration_frequency
scoreboard players reset * ap.stat.barrier
scoreboard players reset * ap.stat.barrier_max
scoreboard players reset * ap.stat.hunger

# Operazioni vita
scoreboard players reset * ap.incoming_heal
scoreboard players reset * ap.incoming_damage
scoreboard players reset * ap.melee_damage
scoreboard players reset * ap.ability_damage
scoreboard players reset * ap.recent_damage
scoreboard players reset * ap.recent_damage.timer
scoreboard players reset * ap.sword.iframes

# Operazioni esperienza
scoreboard players reset * ap.experience_gain
scoreboard players reset * ap.experience_melee
scoreboard players reset * ap.experience_limit
scoreboard players reset * ap.experience_timer
scoreboard players reset * ap.experience_level
scoreboard players reset * ap.experience_cost
scoreboard players reset * ap.experience_combo
scoreboard players reset * ap.experience_combo_hits
scoreboard players reset * ap.experience_combo_gain
scoreboard players reset * ap.experience_combo_damage

# Contatori abilità
scoreboard players reset * ap.counter.offensive
scoreboard players reset * ap.counter.support
scoreboard players reset * ap.counter.support2
scoreboard players reset * ap.counter.utility
scoreboard players reset * ap.counter.utility2
scoreboard players reset * ap.counter.ultimate
scoreboard players reset * ap.counter.ultimate2

# Durata abilità
scoreboard players reset * ap.duration.support
scoreboard players reset * ap.duration.offensive
scoreboard players reset * ap.duration.utility

# Condizioni abilità
scoreboard players reset * ap.condition.utility
scoreboard players reset * ap.condition.offensive
scoreboard players reset * ap.condition.support
scoreboard players reset * ap.condition.ultimate

# Gittata raycast condizioni
scoreboard players reset * ap.condition_range.offensive
scoreboard players reset * ap.condition_range.support
scoreboard players reset * ap.condition_range.utility
scoreboard players reset * ap.condition_range.ultimate
# Anteprima dell'aggancio (arenaproject:skills/auxiliary/range_preview/show)
scoreboard players reset * ap.preview.phase
scoreboard players reset * ap.preview.dot
scoreboard players reset * ap.preview.target
scoreboard players reset * ap.preview.lock
scoreboard players reset * ap.preview.memory
scoreboard players reset * ap.preview.spin

# Cooldown abilità
scoreboard players reset * ap.cooldown.offensive
scoreboard players reset * ap.cooldown.utility
scoreboard players reset * ap.cooldown.support
scoreboard players reset * ap.cooldown.ultimate

# Timer delle cooldown
scoreboard players reset * ap.cooldown.utility_timer
scoreboard players reset * ap.cooldown.support_timer
scoreboard players reset * ap.cooldown.ultimate_timer

# Antispam abilità
scoreboard players reset * ap.antispam.offensive
scoreboard players reset * ap.antispam.utility
scoreboard players reset * ap.antispam.support
scoreboard players reset * ap.antispam.ultimate

# Antispam abilità (feedback "nessun bersaglio")
scoreboard players reset * ap.antispam_target.offensive
scoreboard players reset * ap.antispam_target.utility
scoreboard players reset * ap.antispam_target.support
scoreboard players reset * ap.antispam_target.ultimate

# Statistiche summon
scoreboard players reset * ap.summon.health
scoreboard players reset * ap.summon.iframes
scoreboard players reset * ap.summon.link
scoreboard players reset * ap.target

# Utilità
scoreboard players reset * ap.bool
scoreboard players reset * ap.counter
scoreboard players reset * ap.deaths
scoreboard players reset * ap.multiplier
scoreboard players reset * ap.sound
scoreboard players reset * ap.range
scoreboard players reset * ap.raycast
scoreboard players reset * ap.anticamp

# Info partita
scoreboard players reset * ap.player.amount
scoreboard players reset * ap.match.seconds
scoreboard players reset * ap.match.minutes
scoreboard players reset * ap.round.seconds
scoreboard players reset * ap.round.minutes
scoreboard players reset * ap.player.hearts
scoreboard players reset * ap.round.wins

## Statistiche post-partita
# Danno
scoreboard players reset * ap.poststat.melee_inflicted
scoreboard players reset * ap.poststat.ability_inflicted
scoreboard players reset * ap.poststat.best_combo
scoreboard players reset * ap.poststat.summon_damage_inflicted
# Difesa
scoreboard players reset * ap.poststat.total_damage_received
scoreboard players reset * ap.poststat.melee_damage_received
scoreboard players reset * ap.poststat.damage_halved
scoreboard players reset * ap.poststat.barrier_absorbed
scoreboard players reset * ap.poststat.ability_damage_received
# Cure
scoreboard players reset * ap.poststat.instant_heal_received
scoreboard players reset * ap.poststat.regen_healed
scoreboard players reset * ap.poststat.regen_lost
scoreboard players reset * ap.poststat.total_heal_received
# XP
scoreboard players reset * ap.poststat.total_xp_generated
scoreboard players reset * ap.poststat.timer_xp_generated
scoreboard players reset * ap.poststat.melee_xp_generated
scoreboard players reset * ap.poststat.slice_xp_generated
scoreboard players reset * ap.poststat.grapple_xp_generated
scoreboard players reset * ap.poststat.xp_wasted
# Obiettivi
scoreboard players reset * ap.poststat.powerup_picked

# Potenziamenti
scoreboard players reset * ap.powerup.anim_timer
scoreboard players reset * ap.powerup.berserk_timer
scoreboard players reset * ap.powerup.ice_timer
scoreboard players reset * ap.powerup.ring
scoreboard players reset * ap.powerup.melody
scoreboard players reset * ap.powerup.countdown

# Movimento proiettili
scoreboard players reset * ap.motion.x1
scoreboard players reset * ap.motion.x2
scoreboard players reset * ap.motion.z1
scoreboard players reset * ap.motion.z2
scoreboard players reset * ap.motion.y1
scoreboard players reset * ap.motion.y2

# Selezione abilità
scoreboard players reset * ap.selection.nav
scoreboard players reset * ap.counter.selection

# Sensibili alle abilità
scoreboard players reset * ap.freeze_breath.counter
scoreboard players reset * ap.burning_breath.time
scoreboard players reset * ap.burning_breath.cut
scoreboard players reset * ap.power_song.time
scoreboard players reset * ap.power_song.speed
scoreboard players reset * ap.power_song.bonus
scoreboard players reset * ap.end_teleport.counter
scoreboard players reset * ap.squid_ink.hits
scoreboard players reset * ap.portal.hold
scoreboard players reset * ap.grapple.hold
scoreboard players reset * ap.grapple.presses
scoreboard players reset * ap.grapple.still
scoreboard players reset * ap.grapple.boost
scoreboard players reset * ap.impulse.left
scoreboard players reset * ap.impulse.up
scoreboard players reset * ap.impulse.forward
scoreboard players reset * ap.impulse.on
scoreboard players reset * ap.cactus.time
scoreboard players reset * ap.cactus.spines
scoreboard players reset * ap.cactus.pulse
scoreboard players reset * ap.cactus.hold

# Abilità a carica
scoreboard players reset * ap.charging.amount
scoreboard players reset * ap.charging.hold
scoreboard players reset * ap.charging.timer

# Effetti comuni
scoreboard players reset * ap.effect.immobilized
scoreboard players reset * ap.effect.stunned
scoreboard players reset * ap.effect.barrier
scoreboard players reset * ap.effect.poisoned
scoreboard players reset * ap.effect.slowed
scoreboard players reset * ap.effect.poison_source
scoreboard players reset * ap.effect.poison_next
scoreboard players reset * ap.effect.weakness
scoreboard players reset * ap.effect.weakened
scoreboard players reset * ap.effect.weakness_next
scoreboard players reset * ap.effect.disarmed
scoreboard players reset * ap.disarm.lock
scoreboard players reset * ap.disarm.shown

# Impostazioni del giocatore
scoreboard players reset * ap.pref.bar_health
scoreboard players reset * ap.pref.bar_recent
scoreboard players reset * ap.pref.recent_ticks
scoreboard players reset * ap.pref.bar_regen
scoreboard players reset * ap.pref.bar_combo
scoreboard players reset * ap.pref.bar_barrier
scoreboard players reset * ap.pref.bar_effects
scoreboard players reset * ap.pref.bar_cooldowns
scoreboard players reset * ap.pref.chat_damage
scoreboard players reset * ap.pref.chat_heal
scoreboard players reset * ap.pref.ult_ready
scoreboard players reset * ap.pref.util_ready
scoreboard players reset * ap.pref.supp_ready
scoreboard players reset * ap.pref.low_health
scoreboard players reset * ap.pref.low_at

# Melodie degli avvisi
scoreboard players reset * ap.melody.util
scoreboard players reset * ap.melody.fangs
scoreboard players reset * ap.melody.song
scoreboard players reset * ap.melody.song_end
scoreboard players reset * ap.melody.supp
scoreboard players reset * ap.melody.ult
scoreboard players reset * ap.melody.low
scoreboard players reset * ap.melody.low_done
scoreboard players reset * ap.melody.rebirth
scoreboard players reset * ap.melody.phoenix
scoreboard players reset * ap.melody.intro

# Animazione
scoreboard players reset * ap.animation
scoreboard players reset * ap.killer
