######################################################################
## Chiamata da arenaproject:powerup/logic/pick                      ##
## Esecutore: il giocatore                                          ##
## Macro: arenaproject:match_data mode.powerups[tipo] (displayName, ##
##        color)                                                    ##
## Annuncia a tutti chi ha raccolto il potenziamento.               ##
######################################################################

$tellraw @a [{"text":"ᴘᴏᴛᴇɴᴢɪᴀᴍᴇɴᴛᴏ","color":"light_purple","bold":true}, \
    {"text":" > ","color":"dark_gray","bold":false}, \
        {"selector":"@s","color":"white","bold":false}, \
        {"text":" ha raccolto ","color":"gray","bold":false}, \
        {"text":"$(displayName)","color":"$(color)","bold":false}, \
        {"text":"!","color":"gray","bold":false}]
