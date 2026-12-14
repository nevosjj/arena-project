###########################################################
## Chiamata da arenaproject:effects/stun/end ||          ##
## arenaproject:match/clean/skill_state                  ##
## Esecutore: il giocatore                               ##
## Toglie durata, modificatori e patate, senza rimettere ##
## gli oggetti                                           ##
###########################################################

scoreboard players reset @s ap.effect.stunned
attribute @s minecraft:movement_speed modifier remove arenaproject:effect/stunned
attribute @s minecraft:jump_strength modifier remove arenaproject:effect/stunned

clear @s *[custom_data~{ap_stun:1b}]
execute at @s as @e[type=item,distance=..16] if items entity @s contents *[custom_data~{ap_stun:1b}] run kill @s
