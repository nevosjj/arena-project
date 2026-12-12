##########################################################
## Chiamata da arenaproject:lobby/start                 ##
## Esecutore: un giocatore della partita                ##
## Copia le sue impostazioni dal pacchetto di richiesta ##
## negli score ap.pref.* (on/off: 1 o 0). La lobby le   ##
## manda sempre tutte, default compresi. Gli avvisi     ##
## (ultReady, utilReady, suppReady, lowHealth,          ##
## lowHealthAt) non si copiano finché non ci sono le    ##
## melodie                                              ##
##########################################################

execute store result storage arenaproject:lobby temp.pid int 1 run scoreboard players get @s nevlobby.pid
function arenaproject:lobby/start/prefs_read with storage arenaproject:lobby temp

# Actionbar
execute store result score @s ap.pref.bar_health run data get storage arenaproject:lobby temp.prefs.barHealth
execute store result score @s ap.pref.bar_recent run data get storage arenaproject:lobby temp.prefs.barRecent
execute store result score @s ap.pref.bar_regen run data get storage arenaproject:lobby temp.prefs.barRegen
execute store result score @s ap.pref.bar_combo run data get storage arenaproject:lobby temp.prefs.barCombo
# Durata dei danni recenti: da secondi a tick
execute store result score @s ap.pref.recent_ticks run data get storage arenaproject:lobby temp.prefs.barRecentTime 20

# Chat
execute store result score @s ap.pref.chat_damage run data get storage arenaproject:lobby temp.prefs.chatDamage
execute store result score @s ap.pref.chat_heal run data get storage arenaproject:lobby temp.prefs.chatHeal

data remove storage arenaproject:lobby temp
