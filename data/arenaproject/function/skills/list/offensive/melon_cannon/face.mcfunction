###################################################################
## Chiamata da melon_cannon/{setup,wall,turned}                  ##
## Esecutore e posizione: il melone                              ##
## Lo gira verso dove va (solo in orizzontale): rotola in avanti ##
###################################################################

execute store result storage arenaproject:game_memory melon_face.x int 1 run scoreboard players get @s ap.motion.x1
execute store result storage arenaproject:game_memory melon_face.z int 1 run scoreboard players get @s ap.motion.z1
function arenaproject:skills/list/offensive/melon_cannon/face_apply with storage arenaproject:game_memory melon_face
data remove storage arenaproject:game_memory melon_face
