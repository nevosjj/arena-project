################################################################
## Chiamata da arenaproject:match/overtime/ring/damage_tick   ##
## Esecutore e posizione: un giocatore fuori dall'anello      ##
## Un colpo del Danno Anello: ringDamage% della vita attuale, ##
## minimo ringDamageMin (provider                             ##
## arenaproject:match/overtime/ring/damage). Uccide solo con  ##
## l'anello chiuso, altrimenti la vita resta almeno a 1.      ##
## Suono: vex ferito, sentito da tutti i giocatori vicini     ##
################################################################

# Un colpo di questo stesso tick ha già finito il round
execute if data storage arenaproject:game_memory round{ended:1b} run return 0

# Feedback, sentito da tutti i giocatori vicini
playsound entity.vex.hurt player @a ~ ~ ~ 1 1

# Riduzione vita
execute store result score @s ap.temp run compute entity @s integer arenaproject:match/overtime/ring/damage
scoreboard players operation @s ap.temp2 = @s ap.stat.current_health
scoreboard players operation @s ap.stat.current_health -= @s ap.temp
execute unless data storage arenaproject:game_memory ring{closed:1b} if score @s ap.stat.current_health matches ..0 run scoreboard players set @s ap.stat.current_health 1
execute if entity @s[tag=admin.immortal] if score @s ap.stat.current_health matches ..0 run scoreboard players set @s ap.stat.current_health 1

# Riepilogo della morte: la vita tolta davvero (vita prima meno vita dopo; mai sotto lo zero)
execute if score @s ap.stat.current_health matches ..-1 run scoreboard players set @s ap.stat.current_health 0
scoreboard players operation @s ap.temp = @s ap.temp2
scoreboard players operation @s ap.temp -= @s ap.stat.current_health
scoreboard players reset @s ap.temp2
function arenaproject:health/recap/ring

# Update display
function arenaproject:match/display/update

# Actionbar subito con la vita nuova (non aspetta il secondo di arenaproject:tick/1second)
function arenaproject:health/auxiliary/actionbar

# Morte
execute if score @s ap.stat.current_health matches ..0 run function arenaproject:match/overtime/ring/kill
