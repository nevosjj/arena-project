#####################################################################
## Chiamato da arenaproject:match/events/overtime/neon             ##
## Esecutore: il giocatore in partita con almeno 2 HP              ##
## Avvelena il giocatore ogni secondo di overtimePoison%           ##
## della vita attuale, minimo overtimePoisonMin                    ##
## (arenaproject:match/overtime/poison). Non uccide: la vita resta ##
## almeno a 1.                                                     ##
#####################################################################

# Feedback
playsound minecraft:entity.player.hurt_sweet_berry_bush ui @s ~ ~ ~ 0.1 2 0.1

# Riduzione vita
execute store result score @s ap.temp run compute entity @s integer arenaproject:match/overtime/poison
scoreboard players operation @s ap.stat.current_health -= @s ap.temp
execute if score @s ap.stat.current_health matches ..0 run scoreboard players set @s ap.stat.current_health 1

# Update display
function arenaproject:match/display/update
