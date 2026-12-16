#########################################################
## Chiamata da arenaproject:match/display/dead         ##
## Esecutore: il giocatore                             ##
## Macro: arenaproject:game_memory sidebarDots         ##
##        (won, left)                                  ##
## Riga del giocatore morto: nome, MORTO, pallini      ##
#########################################################

$scoreboard players display name @s ap.game_display [{"selector":"@s","bold":false,"color":"#b4dadd"}," ",\
    {"text":"ᴍᴏʀᴛᴏ","color":"dark_red","bold":true},{"text":" "},\
    {"text":"$(won)","color":"gold","bold":false},{"text":"$(left)","color":"dark_gray","bold":false}]
