# Feedback audio
playsound entity.player.hurt player @a ~ ~ ~ 5 0
playsound entity.breeze.hurt player @a ~ ~ ~ 5 0.75
particle flash{color:[0.769,0.169,0.388,1.00]} ~ ~ ~ 0 0 0 0 0 force
playsound minecraft:weather.end_flash voice @a ~ ~ ~ 5 2

# Feedback testo
tellraw @a [\
    {"atlas":"minecraft:gui","sprite":"mob_effect/bad_omen"},{"text":" "},\
    {"selector":"@s","color":"dark_red"},\
    {"text":" è morto!","color":"gray"}]

# Operazione
scoreboard players operation @s ap.stat.current_health = @s ap.stat.max_health
scoreboard players add @s ap.death 1

# Modalità spettatore per il perdente
gamemode spectator @s

# Inserimento tag della morte per evitare di chiamare più di una volta questo flusso
# La prevenzione viene fatta in arenaproject:health/math/incoming_damage
tag @s add round.dead

# Rinascita interrotta (uovo distrutto, comandi admin): è una morte vera
execute if entity @s[tag=phoenix_egg.rebirth] at @s run function arenaproject:skills/list/ultimate/phoenix_egg/interrupted
tag @s remove phoenix_egg.rebirth
scoreboard players reset @s ap.melody.rebirth

# Fine del round se resta in vita una squadra sola (da lì incoming_damage annulla tutti i danni).
# In 2v2 con l'alleato ancora vivo il round continua: il morto resta spettatore fino al prossimo
function arenaproject:match/round/team_check

# Niente più XP né anello dell'overtime per il morto (il round può continuare)
tag @s remove energy.activated
execute if entity @s[tag=overtime.outside] run function arenaproject:match/overtime/ring/inside

# Rigenerazione: la pool rimasta si perde
function arenaproject:health/regeneration/remove

# Anti-camp
function arenaproject:match/anticamp/reset

# Fine delle pozioni attive
execute if entity @s[tag=powerup.berserk] run function arenaproject:powerup/types/berserk/end
execute if entity @s[tag=powerup.ice] run function arenaproject:powerup/types/ice/end

# Aggiornamento sidebar (mostra "MORTO")
function arenaproject:match/display/update

## Inserimento dati animazione morte
# ID
execute store result storage arenaproject:game_memory animationTemp.ID int 1.0 run scoreboard players get @s ap.ID
# Nome profilo
loot replace entity @s enderchest.0 loot arenaproject:animation/player_name
data modify storage arenaproject:game_memory animationTemp.profileName set from entity @s EnderItems[0].components."minecraft:custom_name".hover_event.name
# Animazione equipaggiata
## PER ORA L'ANIMAZIONE NON è DINAMICA E CE N'è SOLO UNA ##
data modify storage arenaproject:game_memory animationTemp.death_animation set value "standard"

# Animazione morte
function arenaproject:animation/deaths/general/create_mannequin with storage arenaproject:game_memory animationTemp