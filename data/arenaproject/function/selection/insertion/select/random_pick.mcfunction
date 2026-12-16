####################################################################
## Chiamata da arenaproject:match/round/low_timer                 ##
## || arenaproject:selection/dialog/random/all (Casuale dell'Hub) ##
## Esecutore: il giocatore                                        ##
## Sceglie a caso un'abilità per ogni tipo che manca              ##
## (tag must_select.<tipo>)                                       ##
####################################################################

# Feedback
tellraw @s [{"text":"ᴄᴀꜱᴜᴀʟᴇ","color":"light_purple","bold":true}, \
    {"text":" > ","color":"dark_gray","bold":false}, \
        {"text":"Abilità uscite:","color":"gray","bold":false}]

# Offensiva
data modify storage arenaproject:game_memory temporary.randomSelection.abilityType set value "offensive"
execute if entity @s[tag=must_select.offensive] run function arenaproject:selection/insertion/select/random/pick_type

# Utility
data modify storage arenaproject:game_memory temporary.randomSelection.abilityType set value "utility"
execute if entity @s[tag=must_select.utility] run function arenaproject:selection/insertion/select/random/pick_type

# Support
data modify storage arenaproject:game_memory temporary.randomSelection.abilityType set value "support"
execute if entity @s[tag=must_select.support] run function arenaproject:selection/insertion/select/random/pick_type

# Ultimate
data modify storage arenaproject:game_memory temporary.randomSelection.abilityType set value "ultimate"
execute if entity @s[tag=must_select.ultimate] run function arenaproject:selection/insertion/select/random/pick_type

# Pulizia
scoreboard players reset #array_dim
data remove storage arenaproject:game_memory temporary
