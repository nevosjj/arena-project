##################################################################
## Chiamata da arenaproject:match/events/powerup/logic/announce ##
## Macro: arenaproject:game_memory temporary.powerup            ##
##        (displayName, color, warning)                         ##
## Annuncia a tutti quale potenziamento arriva e quando         ##
## (la melodia parte dal marker in anteprima).                  ##
##################################################################

# Feedback in chat
$tellraw @a [{"text":"ᴘᴏᴛᴇɴᴢɪᴀᴍᴇɴᴛᴏ","color":"light_purple","bold":true}, \
    {"text":" > ","color":"dark_gray","bold":false}, \
        {"text":"$(displayName)","color":"$(color)","bold":false}, \
        {"text":" in arrivo tra $(warning)s!","color":"gray","bold":false}]

# Feedback titolo
title @a times 1 16 1
title @a title [{"text":""}]
$title @a subtitle [{"text":"$(displayName)","color":"$(color)","bold":true}, \
    {"text":" ɪɴ ᴀʀʀɪᴠᴏ","color":"light_purple","bold":true}]

# Sidebar
function arenaproject:match/display/powerup/incoming
