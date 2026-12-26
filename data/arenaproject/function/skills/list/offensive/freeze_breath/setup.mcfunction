#######################################################################
## Chiamata da arenaproject:skills/list/offensive/freeze_breath/init ##
## Esecutore e posizione: il marker | Rotazione: il caster           ##
#######################################################################

# Parametri della spirale (technical.shape + distance, copiati nel marker da assign_data)
    # Tutti i calcoli leggono da qui: arenaproject:skills/freeze_breath/* (context_*_provider)
data modify storage arenaproject:game_memory tempFreezingBreath set from entity @s data.shape
data modify storage arenaproject:game_memory tempFreezingBreath.distance set from entity @s data.distance
data modify storage arenaproject:game_memory tempFreezingBreath.k set value 0

# Danno da ostruito: power * (100 - blockedReduction) / 100, usato da block_reduction
data modify storage arenaproject:game_memory tempFreezingBreath.power set from entity @s data.power
data modify storage arenaproject:game_memory tempFreezingBreath.blockedReduction set from entity @s data.blockedReduction
data modify entity @s data.powerDown set compute default integer arenaproject:skills/freeze_breath/power_down

# Numero di passi: distance / stepLength (arrotondato)
data modify storage arenaproject:game_memory tempFreezingBreath.steps set compute default integer arenaproject:skills/freeze_breath/steps

# Impostazione teamID
execute store result score @s ap.teamID run data get entity @s data.teamID

# Il marker prende la visuale del caster (pitch compreso): l'asse della spirale è dove guardi
tp @s ~ ~ ~ ~ ~

# Selezione unica dei bersagli
    # Raggio che contiene l'intero cono: passi * (stepLength + rangeGrowth)
data modify entity @s data.range set compute default float arenaproject:skills/freeze_breath/select_range
function arenaproject:skills/auxiliary/targeting/select_enemies with entity @s data

# Via chi sta alle spalle del caster, oltre 0,7 blocchi
    # Una sfera enorme centrata dietro fa da semispazio. Rotazione solo orizzontale: vale anche guardando in alto o in basso
execute rotated ~ 0 positioned ^ ^ ^-50 run tag @e[tag=target.selected,distance=..49.3] remove target.selected

# Da vicinissimo: chi tocca con la hitbox un cubo di 1,8 blocchi intorno al caster, appena più avanti
    # I passi misurano la distanza dai piedi: da soli mancano chi è addosso ma più in alto o più in basso (salti, gradini)
execute rotated ~ 0 positioned ^ ^ ^0.3 positioned ~-0.9 ~-0.9 ~-0.9 as @e[tag=target.selected,dx=0.8,dy=0.8,dz=0.8] run function arenaproject:skills/list/offensive/freeze_breath/hit

# Ricorsione
execute at @s run function arenaproject:skills/list/offensive/freeze_breath/recursion

# Chiusura
function arenaproject:skills/auxiliary/targeting/clear
function arenaproject:skills/list/offensive/freeze_breath/end with entity @s data
