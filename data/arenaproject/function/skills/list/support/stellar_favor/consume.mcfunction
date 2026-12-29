#######################################################################
## Chiamata da arenaproject:skills/list/support/stellar_favor/absorb ##
## Esecutore e posizione: il caster | Macro: ID                      ##
## Una stella a caso si rompe e lo cura. Finite le stelle, finisce   ##
## l'abilità                                                         ##
#######################################################################

scoreboard players remove @s ap.counter.support 1

# Stella
$execute as @e[type=item_display,tag=stellar_favor.star,scores={ap.ID=$(ID)},sort=random,limit=1] at @s run function arenaproject:skills/list/support/stellar_favor/star/break with entity @s data

# Feedback: la nota sale a ogni stella persa
function arenaproject:head_text/status {id:"absorbed",text:"ASSORBITO",color:"#B27D00"}
playsound block.amethyst_cluster.break player @a ~ ~ ~ 2 1.4
playsound entity.firework_rocket.twinkle player @a ~ ~ ~ 0.4 1.6
execute if score @s ap.counter.support matches 4.. run playsound block.note_block.chime player @a ~ ~ ~ 2 1
execute if score @s ap.counter.support matches 3 run playsound block.note_block.chime player @a ~ ~ ~ 2 1.122
execute if score @s ap.counter.support matches 2 run playsound block.note_block.chime player @a ~ ~ ~ 2 1.26
execute if score @s ap.counter.support matches 1 run playsound block.note_block.chime player @a ~ ~ ~ 2 1.498
execute if score @s ap.counter.support matches ..0 run playsound block.note_block.chime player @a ~ ~ ~ 2 2

# Cura (solo se vivo; prima di end, che toglie i dati)
$execute if entity @s[tag=!round.dead] run function arenaproject:skills/list/support/stellar_favor/heal with storage arenaproject:game_memory players[{ID:$(ID)}].stellar

execute if score @s ap.counter.support matches ..0 run function arenaproject:skills/list/support/stellar_favor/end
