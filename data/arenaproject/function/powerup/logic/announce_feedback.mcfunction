##########################################################
## Chiamata da arenaproject:powerup/logic/announce      ##
## Macro: arenaproject:game_memory temporary.powerup    ##
##        (displayName, smallName, color, warning)      ##
## Annuncia a tutti quale potenziamento arriva e quando ##
## (la melodia parte dal marker in anteprima).          ##
##########################################################

# Feedback in chat
$tellraw @a[predicate=arenaproject:in_arena] [{"text":"ᴘᴏᴢɪᴏɴᴇ","color":"light_purple","bold":true}, \
    {"text":" > ","color":"dark_gray","bold":false}, \
        {"text":"$(displayName)","color":"$(color)","bold":false}, \
        {"text":" in arrivo tra $(warning)s!","color":"gray","bold":false}]

# Feedback titolo
title @a[predicate=arenaproject:in_arena] times 1 16 1
title @a[predicate=arenaproject:in_arena] title [{"text":""}]
$title @a[predicate=arenaproject:in_arena] subtitle [{"text":"$(smallName)","color":"$(color)","bold":true}, \
    {"text":" ɪɴ ᴀʀʀɪᴠᴏ","color":"light_purple","bold":true}]

# Sidebar
function arenaproject:powerup/display/incoming with storage arenaproject:game_memory temporary.powerup
