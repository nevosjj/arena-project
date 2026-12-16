###################################################
## Chiamato da arenaproject:match/overtime/start ##
## La funzione attiva il sistema di overtime     ##
###################################################

# Abilitazione neon
scoreboard players set #overtime ap.counter 1

# Booleana
scoreboard players set #overtime ap.bool 1

# Riga in fondo (tolta da arenaproject:match/overtime/stop)
scoreboard players set .overtime ap.game_display -2000
scoreboard players display numberformat .overtime ap.game_display blank
$scoreboard players display name .overtime ap.game_display [{"text":">> ","color":"dark_red","bold":true},{"text":"ᴏᴠᴇʀᴛɪᴍᴇ +$(overtimeDamage)%","color":"red","bold":false},{"text":" <<","color":"dark_red","bold":true}]