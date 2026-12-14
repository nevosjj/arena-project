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

# Imposta score globale per prevenire tutti i danni in incoming_damage
## INCOMPATIBILE PER 2V2, BISOGNERA RIPENSARE AL SISTEMA IN BASE A QUANTI GIOCATORI SONO MORTI IN UN TEAM ##
## Bisogna far si che 
## Se sono vivi in un team, per esempio, 2v1, il team con 2 membri può ancora ricevere danni e il team con 1 membro pure
## ma quello che è morto non più.
## Ma se la situazione è tipo 2v0/1v0, quindi se in un team ci sono al più 0 players, tutti i danni sono disabilitati
scoreboard players set #round_ended ap.bool 1

# Inserimento tag della morte per evitare di chiamare più di una volta questo flusso
# La prevenzione viene fatta in arenaproject:health/math/incoming_damage
tag @s add round.dead

# Rigenerazione: la pool rimasta si perde
function arenaproject:health/regeneration/remove

# Anti-camp
function arenaproject:match/anticamp/reset

# Fine del berserk (potenziamento)
execute if entity @s[tag=powerup.berserk] run function arenaproject:powerup/types/berserk/end

# Aggiornamento sidebar (mostra "MORTO")
function arenaproject:match/display/update

# Ottenimento cuori giocatori in uno score
execute store result score @s ap.player.hearts run attribute @s max_health base get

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