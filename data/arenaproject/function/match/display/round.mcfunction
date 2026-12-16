###########################################################
## Chiamata da arenaproject:match/display/setup          ##
## || arenaproject:match/round/new                       ##
## Sidebar: numero del round (#round ap.counter)         ##
###########################################################

scoreboard players display name .roundtitle ap.game_display [{"text":"ʀᴏᴜɴᴅ ","color":"aqua","bold":false},{"score":{"name":"#round","objective":"ap.counter"},"color":"aqua","bold":false}]
