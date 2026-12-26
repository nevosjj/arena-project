########################################################################
## Chiamata da arenaproject:effects/stun/apply ||                     ##
## arenaproject:effects/immobilize/apply ||                           ##
## arenaproject:effects/barrier/absorb ||                             ##
## arenaproject:health/types/ability_damage (Scudo osseo)             ##
## Esecutore e posizione: il giocatore                                ##
## Macro: id (nome per il tag), text, color, background (intero ARGB) ##
## Parola di stato sopra la testa, su uno sfondo pastello. Dura 20    ##
## tick. La stessa parola non si ripete finché si vede ancora: i      ##
## colpi a raffica non ne fanno una pila                              ##
########################################################################

# Già sopra la sua testa
tag @s add head_text.owner
$execute as @e[type=text_display,tag=head_text.$(id)] if score @s ap.ID = @a[tag=head_text.owner,limit=1] ap.ID run tag @s add head_text.same
tag @s remove head_text.owner
execute if entity @e[type=text_display,tag=head_text.same] run return run tag @e[type=text_display,tag=head_text.same] remove head_text.same

# Poco più in alto del nome dell'abilità (head_text/ability): se escono insieme non si coprono
$summon text_display ~ ~3.05 ~ {Tags:["head_text","head_text.new","head_text.$(id)"],billboard:"center",alignment:"center",see_through:0b,shadow:0b,background:$(background),line_width:400,brightness:{sky:15,block:15},teleport_duration:18,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.01f,0.01f,0.01f]},text:{text:"$(text)",color:"$(color)",bold:true}}
scoreboard players operation @e[type=text_display,tag=head_text.new] ap.ID = @s ap.ID
scoreboard players set @e[type=text_display,tag=head_text.new] ap.temp 21
tag @e[type=text_display,tag=head_text.new] remove head_text.new
