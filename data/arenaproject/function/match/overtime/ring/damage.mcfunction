###################################################################
## Chiamata da arenaproject:match/overtime/ring/damage_tick      ##
## Esecutore: un giocatore fuori dall'anello con almeno 2 HP     ##
## Un colpo del Danno Anello: ringDamage% della vita attuale,    ##
## minimo ringDamageMin (provider                                ##
## arenaproject:match/overtime/ring/damage). Non uccide: la vita ##
## resta almeno a 1. Suono: vex ferito,                          ##
## sentito da tutti i giocatori vicini                           ##
###################################################################

# Feedback, sentito da tutti i giocatori vicini
playsound entity.vex.hurt player @a ~ ~ ~ 1 1

# Riduzione vita
execute store result score @s ap.temp run compute entity @s integer arenaproject:match/overtime/ring/damage
scoreboard players operation @s ap.stat.current_health -= @s ap.temp
execute if score @s ap.stat.current_health matches ..0 run scoreboard players set @s ap.stat.current_health 1

# Riepilogo della morte
function arenaproject:health/recap/ring

# Update display
function arenaproject:match/display/update

# Actionbar subito con la vita nuova (non aspetta il secondo di arenaproject:tick/1second)
function arenaproject:health/auxiliary/actionbar
