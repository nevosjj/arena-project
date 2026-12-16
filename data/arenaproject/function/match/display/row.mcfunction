#########################################################
## Chiamata da arenaproject:match/display/update       ##
## Esecutore: il giocatore                             ##
## Macro: arenaproject:game_memory sidebarDots         ##
##        (won, left)                                  ##
## Riga del giocatore: nome, vita, pallini dei round   ##
#########################################################

$scoreboard players display name @s ap.game_display [{"selector":"@s","bold":false,"color":"#b4dadd"}," ",\
    {"score":{name:"@s","objective":"ap.game_display"},"color":"green","bold":false},"",\
    {"atlas":"minecraft:gui","sprite":"mob_effect/regeneration","bold":false},{"text":" "},\
    {"text":"$(won)","color":"gold","bold":false},{"text":"$(left)","color":"dark_gray","bold":false}]
