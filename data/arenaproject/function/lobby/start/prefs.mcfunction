###################################################################
## Chiamata da arenaproject:lobby/start                          ##
## Esecutore: un giocatore della partita                         ##
## Copia le sue impostazioni dal pacchetto di richiesta          ##
## negli score ap.pref.* (on/off: 1 o 0). La lobby le            ##
## manda sempre tutte, default compresi. Dopo                    ##
## arenaproject:match/setup/objectives: serve ap.stat.max_health ##
###################################################################

execute store result storage arenaproject:lobby temp.pid int 1 run scoreboard players get @s nevlobby.pid
function arenaproject:lobby/start/prefs_read with storage arenaproject:lobby temp

# Actionbar
execute store result score @s ap.pref.bar_health run data get storage arenaproject:lobby temp.prefs.barHealth
execute store result score @s ap.pref.bar_recent run data get storage arenaproject:lobby temp.prefs.barRecent
execute store result score @s ap.pref.bar_regen run data get storage arenaproject:lobby temp.prefs.barRegen
execute store result score @s ap.pref.bar_combo run data get storage arenaproject:lobby temp.prefs.barCombo
execute store result score @s ap.pref.bar_barrier run data get storage arenaproject:lobby temp.prefs.barBarrier
execute store result score @s ap.pref.bar_effects run data get storage arenaproject:lobby temp.prefs.barEffects
# Ricariche (choice, testo): 0 actionbar lunghe, 1 corte, 2 numeri sui vetri
scoreboard players set @s ap.pref.bar_cooldowns 0
execute if data storage arenaproject:lobby temp.prefs{barCooldowns:"short"} run scoreboard players set @s ap.pref.bar_cooldowns 1
execute if data storage arenaproject:lobby temp.prefs{barCooldowns:"glass"} run scoreboard players set @s ap.pref.bar_cooldowns 2
# Durata dei danni recenti: da secondi a tick
execute store result score @s ap.pref.recent_ticks run data get storage arenaproject:lobby temp.prefs.barRecentTime 20

# Chat
execute store result score @s ap.pref.chat_damage run data get storage arenaproject:lobby temp.prefs.chatDamage
execute store result score @s ap.pref.chat_heal run data get storage arenaproject:lobby temp.prefs.chatHeal

# Avvisi (arenaproject:melody/*)
execute store result score @s ap.pref.ult_ready run data get storage arenaproject:lobby temp.prefs.ultReady
execute store result score @s ap.pref.util_ready run data get storage arenaproject:lobby temp.prefs.utilReady
execute store result score @s ap.pref.supp_ready run data get storage arenaproject:lobby temp.prefs.suppReady
execute store result score @s ap.pref.low_health run data get storage arenaproject:lobby temp.prefs.lowHealth
# Soglia in HP: percentuale della vita massima
execute store result score @s ap.pref.low_at run compute entity @s integer arenaproject:melody/low_at

# Aspetto: armatura e testa nella memoria del giocatore (arenaproject:outfit/*)
function arenaproject:outfit/setup
# Giustiziamento (cosmetico) nella memoria del giocatore
function arenaproject:outfit/execution

data remove storage arenaproject:lobby temp
