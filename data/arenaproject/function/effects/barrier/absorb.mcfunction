###############################################################
## Chiamata da arenaproject:health/math/incoming_damage, al  ##
## posto del resto della funzione (danno > 0, barriera > 0)  ##
## Esecutore: chi subisce il danno                           ##
## Macro: arenaproject:game_memory damageFeedback            ##
##        (abilitySource, playerName)                        ##
## Il colpo, già ridotto dalle difese, va sulla barriera e   ##
## l'eccesso si perde. Vita, rigenerazione, danni recenti e  ##
## Catena vampirica non cambiano                             ##
###############################################################

# Feedback in chat
$execute if score @s ap.ability_damage matches 1.. if score @s ap.pref.chat_damage matches 1 run \
    tellraw @s [ \
    {"atlas":"minecraft:gui","sprite":"mob_effect/absorption"},\
    {"text":" > ","color":"dark_gray","bold":false},\
    {"text":"-","color":"yellow","bold":false},\
    {"score":{objective:"ap.incoming_damage","name":"@s"},"color":"yellow","bold":false},\
    {"text":" alla barriera da ","color":"gray","bold":false},\
    {"text":"$(abilitySource)"},\
    {"text":" di ","color":"gray","bold":false},\
    {"text":"$(playerName)"},\
    {"text":"!","color":"gray","bold":false}\
    ]

# Feedback in-game text_display
execute store result storage arenaproject:game_memory damageFeedback.text int 1.0 run scoreboard players get @s ap.incoming_damage
execute at @s run function arenaproject:health/texts/barrier with storage arenaproject:game_memory damageFeedback

# Parola di stato
execute at @s run function arenaproject:head_text/status {id:"absorbed",text:"ASSORBITO",color:"#B27D00",background:-1325403720}

# Suono
execute at @s run playsound minecraft:block.amethyst_cluster.break player @a ~ ~ ~ 2 1.75

## STATISTICHE POST-PARTITA
# Conta il colpo intero, anche l'eccesso. Per chi attacca è danno inflitto,
# per chi subisce va solo negli assorbiti (non nei danni ricevuti)
scoreboard players operation @s ap.poststat.barrier_absorbed += @s ap.incoming_damage
execute if score @s ap.melee_damage matches 1.. run scoreboard players operation @a[tag=damage.dealer] ap.poststat.melee_inflicted += @s ap.incoming_damage
$execute if score @s ap.ability_damage matches 1.. run tag $(playerName) add damage.ability_dealer
scoreboard players operation @a[tag=damage.ability_dealer] ap.poststat.ability_inflicted += @s ap.incoming_damage
tag @a[tag=damage.ability_dealer] remove damage.ability_dealer

# Rimozione; a 0 la barriera si rompe
scoreboard players operation @s ap.stat.barrier -= @s ap.incoming_damage
execute if score @s ap.stat.barrier matches ..0 at @s run playsound minecraft:block.ice_crystal.break player @a ~ ~ ~ 2 0.8
execute if score @s ap.stat.barrier matches ..0 run function arenaproject:effects/barrier/end

# Aggiornamento actionbar
function arenaproject:health/auxiliary/actionbar

# Reset
data remove storage arenaproject:game_memory damageFeedback
scoreboard players reset @s ap.melee_damage
scoreboard players reset @s ap.ability_damage
scoreboard players reset @s ap.incoming_damage

# Cura (vita vanilla, come in incoming_damage)
effect give @s instant_health 1 10 true

