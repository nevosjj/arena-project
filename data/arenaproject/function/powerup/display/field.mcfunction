###################################################
## Chiamata da arenaproject:powerup/logic/appear ##
## Macro: arenaproject:match_data mode           ##
##        powerups[tipo] (smallName, color)      ##
## Sidebar: potenziamento in campo.              ##
###################################################

$scoreboard players display name .poweruptitle ap.game_display [{"text":"$(smallName)","color":"$(color)","bold":false},{"text":" ɪɴ ᴄᴀᴍᴘᴏ","color":"green","bold":false}]
