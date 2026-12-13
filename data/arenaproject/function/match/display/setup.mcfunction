# Imposta il titolo
scoreboard objectives setdisplay sidebar ap.game_display
scoreboard objectives modify ap.game_display displayautoupdate true
scoreboard objectives modify ap.game_display displayname [{"text":"Arena Project","color":"#d8bb19","bold":true}]

# Imposta numerazione vuota
scoreboard players display numberformat .space0 ap.game_display blank
scoreboard players display numberformat .space1 ap.game_display blank
scoreboard players display numberformat .space2 ap.game_display blank
scoreboard players display numberformat .space3 ap.game_display blank

# Imposta score di ordine
scoreboard players set .space0 ap.game_display 3001
scoreboard players set .space1 ap.game_display 3000
scoreboard players set .space2 ap.game_display 2996
scoreboard players set .space3 ap.game_display -1001

# Imposta nomi
scoreboard players display name .space0 ap.game_display [{"text":"made by nevosjj","color":"gray"}]
scoreboard players display name .space1 ap.game_display ""
scoreboard players display name .space2 ap.game_display ""
scoreboard players display name .space3 ap.game_display ""

# Imposta intitolazione "INFORMAZIONI"
scoreboard players set .infotitle ap.game_display 2999
scoreboard players display name .infotitle ap.game_display [{"text":"> ","color":"dark_gray","bold":true},{"text":"ɪɴꜰᴏʀᴍᴀᴢɪᴏɴɪ","color":"dark_aqua","bold":false}]
scoreboard players display numberformat .infotitle ap.game_display blank

# Imposta intitolazione "INFORMAZIONI" > "TEMPO"
scoreboard players set .timetitle ap.game_display 2998
scoreboard players display name .timetitle ap.game_display [{"text":"ᴛᴇᴍᴘᴏ 00:00","color":"gold","bold":false}]
scoreboard players display numberformat .timetitle ap.game_display blank

# Imposta intitolazione "INFORMAZIONI" > "POWERUP"
scoreboard players set .poweruptitle ap.game_display 2997
scoreboard players display name .poweruptitle ap.game_display [{"text":"ᴘᴏᴛᴇɴᴢɪᴀᴍᴇɴᴛᴏ","color":"light_purple","bold":false},{"text":" ɴᴇꜱꜱᴜɴᴏ","color":"gray","bold":false}]
scoreboard players display numberformat .poweruptitle ap.game_display blank

# Imposta intitolazione "GIOCATORI"
scoreboard players set .playerstitle ap.game_display 2995
scoreboard players display name .playerstitle ap.game_display [{"text":"> ","color":"dark_gray","bold":true},{"text":"ɢɪᴏᴄᴀᴛᴏʀɪ","color":"dark_aqua","bold":false}]
scoreboard players display numberformat .playerstitle ap.game_display blank

# Imposta intitolazione "OVERTIME" (Che sarà vuoto all'inizio
scoreboard players set .overtime ap.game_display -2000
scoreboard players display name .overtime ap.game_display ""
scoreboard players display numberformat .overtime ap.game_display blank

# Impostazione score dei giocatori
execute as @a[tag=in_game] run scoreboard players display numberformat @s ap.game_display blank
execute as @a[tag=in_game] run scoreboard players operation @s ap.game_display = @s ap.stat.current_health