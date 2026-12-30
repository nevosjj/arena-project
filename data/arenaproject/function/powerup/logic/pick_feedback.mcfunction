######################################################################
## Chiamata da arenaproject:powerup/logic/pick                      ##
## Esecutore: il giocatore                                          ##
## Macro: arenaproject:match_data mode.powerups[tipo] (displayName, ##
##        color)                                                    ##
## Annuncia a tutti chi ha bevuto la pozione, con il sorso          ##
## (il suono del tipo lo dà la sua funzione pick).                  ##
######################################################################

$tellraw @a[predicate=arenaproject:in_arena] [{"text":"ᴘᴏᴢɪᴏɴᴇ","color":"light_purple","bold":true}, \
    {"text":" > ","color":"dark_gray","bold":false}, \
        {"selector":"@s","color":"white","bold":false}, \
        {"text":" ha bevuto la ","color":"gray","bold":false}, \
        {"text":"$(displayName)","color":"$(color)","bold":false}, \
        {"text":"!","color":"gray","bold":false}]

# Sorso, sentito da chi è vicino
playsound entity.generic.drink player @a ~ ~ ~ 2 1
