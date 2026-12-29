############################################################
## Chiamata da arenaproject:powerup/types/heal/pick ||    ##
## power_song/member/shield, o da comando                 ##
## Esecutore: il giocatore che riceve la barriera         ##
## Macro: amount (HP), duration (tick)                    ##
## Barriera: i colpi vanno su di lei e non sulla vita     ##
## (effects/barrier/absorb). Il Danno Anello la           ##
## ignora. Non si somma: sostituisce HP e durata di       ##
## quella attuale solo se è maggiore o uguale agli HP che ##
## le restano. Il guscio di vetro riparte intero          ##
############################################################

# Quella attuale è più grande: resta
$execute if score @s ap.stat.barrier matches $(amount).. unless score @s ap.stat.barrier matches $(amount) run return 0

$scoreboard players set @s ap.stat.barrier $(amount)
$scoreboard players set @s ap.stat.barrier_max $(amount)
$scoreboard players set @s ap.effect.barrier $(duration)

# Guscio
execute store result storage arenaproject:game_memory barrier.ID int 1 run scoreboard players get @s ap.ID
execute at @s run function arenaproject:effects/barrier/shell/summon with storage arenaproject:game_memory barrier
data remove storage arenaproject:game_memory barrier

function arenaproject:health/auxiliary/actionbar
