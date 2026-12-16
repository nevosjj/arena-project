##############################################################
## Chiamata da arenaproject:powerup/logic/announce_feedback ##
## Macro: arenaproject:game_memory temporary.powerup        ##
##        (smallName, color)                                ##
## Sidebar: potenziamento in arrivo.                        ##
##############################################################

$scoreboard players display name .poweruptitle ap.game_display [{"text":"$(smallName)","color":"$(color)","bold":false},{"text":" ɪɴ ᴀʀʀɪᴠᴏ...","color":"yellow","bold":false}]
