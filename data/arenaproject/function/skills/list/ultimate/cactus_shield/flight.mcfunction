##########################################
## Chiamata da arenaproject:tick/skills ##
## Esecutore: una spina in volo         ##
##########################################

scoreboard players remove @s ap.animation 1
execute if score @s ap.animation matches ..0 run kill @s
