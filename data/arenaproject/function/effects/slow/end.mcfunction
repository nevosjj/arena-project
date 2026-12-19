####################################################
## Chiamata da arenaproject:effects/slow/tick ||  ##
## arenaproject:skills/auxiliary/remove_debuff || ##
## arenaproject:match/clean/skill_state           ##
## Esecutore: il giocatore                        ##
####################################################

scoreboard players reset @s ap.effect.slowed
attribute @s minecraft:movement_speed modifier remove arenaproject:effect/slowed
attribute @s minecraft:jump_strength modifier remove arenaproject:effect/slowed
