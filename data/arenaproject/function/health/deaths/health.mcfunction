# Feedback audio
playsound entity.player.hurt player @a ~ ~ ~ 5 0
playsound entity.breeze.hurt player @a ~ ~ ~ 5 0.75
particle flash{color:[0.769,0.169,0.388,1.00]} ~ ~ ~ 0 0 0 0 0 force
playsound minecraft:weather.end_flash voice @a ~ ~ ~ 5 2

# Feedback testo
tellraw @a[predicate=arenaproject:in_arena] [\
    {"atlas":"minecraft:gui","sprite":"mob_effect/bad_omen"},{"text":" "},\
    {"selector":"@s","color":"dark_red"},\
    {"text":" è morto!","color":"gray"}]

# Riepilogo dei danni del round, solo al morto
function arenaproject:health/recap/show

# Operazione
scoreboard players operation @s ap.stat.current_health = @s ap.stat.max_health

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

# Timer di fine round e giustiziamento (arenaproject:animation/deaths/<nome>)
function arenaproject:animation/deaths/general/start
