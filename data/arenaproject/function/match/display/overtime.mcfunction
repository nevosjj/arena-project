####################################################
## Chiamato da arenaproject:match/events/overtime ##
## La funzione attiva il sistema di overtime      ##
####################################################

# Abilitazione neon
scoreboard players set #overtime ap.counter 1

# Booleana
scoreboard players set #overtime ap.bool 1

# Imposta l'ordine
$scoreboard players display name .overtime ap.game_display [{"text":">> ","color":"dark_red","bold":true},{"text":"ᴏᴠᴇʀᴛɪᴍᴇ +$(overtimeDamage)%","color":"red","bold":false},{"text":" <<","color":"dark_red","bold":true}]