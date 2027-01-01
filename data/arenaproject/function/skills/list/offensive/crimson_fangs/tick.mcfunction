#######################################################################
## Chiamata da arenaproject:tick/skills                              ##
## Esecutore: giocatore con crimson_fangs.active, alla sua posizione ##
## Durata: a 0 le cariche rimaste si perdono                         ##
#######################################################################

# Morto (in 2v2 il round continua): finisce subito
execute if entity @s[tag=round.dead] run return run function arenaproject:skills/list/offensive/crimson_fangs/end

scoreboard players remove @s ap.duration.offensive 1
execute if score @s ap.duration.offensive matches ..0 run return run function arenaproject:skills/list/offensive/crimson_fangs/end

# Seconda nota dell'attivazione
execute if score @s ap.melody.fangs matches 0.. run function arenaproject:skills/list/offensive/crimson_fangs/note

# Aura
particle dust_color_transition{from_color:[0.863,0.078,0.235],to_color:[0.25,0.25,0.25],scale:0.6} ~ ~1 ~ 0.3 0.45 0.3 0 1
