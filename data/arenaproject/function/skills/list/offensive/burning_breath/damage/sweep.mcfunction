##########################################################################################
## Chiamata da arenaproject:skills/list/offensive/burning_breath/setup || damage/pulse  ##
## Esecutore e posizione: il marker | Rotazione: il cono                                ##
## Colpisce una volta ogni nemico nel cono, con le stesse regole di Respiro congelante  ##
## tempFreezingBreath: power, steps (fin dove arriva), burn e healCutDown (solo fiamme) ##
##########################################################################################

# Bersagli
function arenaproject:skills/auxiliary/targeting/select_enemies with entity @s data
    # Via chi sta alle spalle, oltre 0,7 blocchi (una sfera enorme centrata dietro fa da semispazio)
execute rotated ~ 0 positioned ^ ^ ^-50 run tag @e[tag=target.selected,distance=..49.3] remove target.selected
execute unless entity @e[tag=target.selected] run return run function arenaproject:skills/auxiliary/targeting/clear

# Danno di questo colpo, intero e dietro un muro
data modify storage arenaproject:game_memory targetSource.power set from storage arenaproject:game_memory tempFreezingBreath.power
data modify storage arenaproject:game_memory targetSource.burn set from storage arenaproject:game_memory tempFreezingBreath.burn
data modify storage arenaproject:game_memory tempFreezingBreath.powerDown set compute default integer arenaproject:skills/freeze_breath/power_down

# Da vicinissimo: chi tocca con la hitbox un cubo di 1,8 blocchi intorno all'origine, appena più avanti
execute rotated ~ 0 positioned ^ ^ ^0.3 positioned ~-0.9 ~-0.9 ~-0.9 as @e[tag=target.selected,dx=0.8,dy=0.8,dz=0.8] run function arenaproject:skills/list/offensive/burning_breath/damage/hit

# Lungo il cono
data modify storage arenaproject:game_memory tempFreezingBreath.k set value 0
function arenaproject:skills/list/offensive/burning_breath/damage/walk

function arenaproject:skills/auxiliary/targeting/clear
