#############################################################
## Chiamata da arenaproject:match/start                    ##
## Crea la sidebar della partita (ap.game_display).        ##
## Righe, dall'alto (score di ordine):                     ##
##   3000 vuota, 2999 INFORMAZIONI, 2998 ROUND, 2997 TEMPO ##
##   2996 POTENZIAMENTO, 2995 vuota, 2994 GIOCATORI,       ##
##   giocatori (score = vita), -1001 vuota,                ##
##   -2000 OVERTIME (solo durante l'overtime),             ##
##   -3000 "made by nevosjj"                               ##
## Maiuscoletto ovunque, tranne i nickname                 ##
#############################################################

# Titolo
scoreboard objectives setdisplay sidebar ap.game_display
scoreboard objectives modify ap.game_display displayautoupdate true
scoreboard objectives modify ap.game_display displayname [{"text":"ᴀʀᴇɴᴀ ᴘʀᴏᴊᴇᴄᴛ","color":"#d8bb19","bold":true}]

# Righe vuote
scoreboard players set .space1 ap.game_display 3000
scoreboard players set .space2 ap.game_display 2995
scoreboard players set .space3 ap.game_display -1001
scoreboard players display numberformat .space1 ap.game_display blank
scoreboard players display numberformat .space2 ap.game_display blank
scoreboard players display numberformat .space3 ap.game_display blank
scoreboard players display name .space1 ap.game_display ""
scoreboard players display name .space2 ap.game_display ""
scoreboard players display name .space3 ap.game_display ""

# Firma, in fondo
scoreboard players set .credits ap.game_display -3000
scoreboard players display numberformat .credits ap.game_display blank
scoreboard players display name .credits ap.game_display [{"text":"ᴍᴀᴅᴇ ʙʏ ","color":"dark_gray"},{"text":"nevosjj","color":"dark_gray"}]

# "INFORMAZIONI"
scoreboard players set .infotitle ap.game_display 2999
scoreboard players display name .infotitle ap.game_display [{"text":"> ","color":"dark_gray","bold":true},{"text":"ɪɴꜰᴏʀᴍᴀᴢɪᴏɴɪ","color":"dark_aqua","bold":false}]
scoreboard players display numberformat .infotitle ap.game_display blank

# "INFORMAZIONI" > "ROUND" (numero in #round ap.counter, aumentato da arenaproject:match/round/new)
scoreboard players set #round ap.counter 1
scoreboard players set .roundtitle ap.game_display 2998
scoreboard players display numberformat .roundtitle ap.game_display blank
function arenaproject:match/display/round

# "INFORMAZIONI" > "TEMPO"
scoreboard players set .timetitle ap.game_display 2997
scoreboard players display name .timetitle ap.game_display [{"text":"ᴛᴇᴍᴘᴏ 00:00","color":"gold","bold":false}]
scoreboard players display numberformat .timetitle ap.game_display blank

# "INFORMAZIONI" > "POTENZIAMENTO"
scoreboard players set .poweruptitle ap.game_display 2996
function arenaproject:powerup/display/none
scoreboard players display numberformat .poweruptitle ap.game_display blank

# "GIOCATORI"
scoreboard players set .playerstitle ap.game_display 2994
scoreboard players display name .playerstitle ap.game_display [{"text":"> ","color":"dark_gray","bold":true},{"text":"ɢɪᴏᴄᴀᴛᴏʀɪ","color":"dark_aqua","bold":false}]
scoreboard players display numberformat .playerstitle ap.game_display blank

# Round vinti: pallini accanto ai giocatori, tanti quante le vite (playerLives, già raddoppiata in lobby/setup)
execute store result score #round_target ap.counter run data get storage arenaproject:match_data/1v1 list.1v1.playerLives 0.5
scoreboard players set @a[tag=in_game] ap.round.wins 0

# Giocatori: score = vita
execute as @a[tag=in_game] run scoreboard players display numberformat @s ap.game_display blank
execute as @a[tag=in_game] run scoreboard players operation @s ap.game_display = @s ap.stat.current_health
