#####################################################################
## Chiamata da arenaproject:skills/activations/flow/marker         ##
## Esecutore: il caster                                            ##
## Il marker resta dove è stato soffiato: un respiro ancora acceso ##
## nello stesso punto ha già il tag burning_breath.ready           ##
#####################################################################

# Feedback audio
function arenaproject:skills/list/offensive/burning_breath/feedback

# Cono
    # Il marker esegue alla sua posizione ma con la rotazione del caster (pitch compreso), come Respiro congelante
execute rotated as @s as @e[type=marker,distance=..2,sort=nearest,limit=1,tag=burning_breath.marker,tag=!burning_breath.ready] positioned as @s run function arenaproject:skills/list/offensive/burning_breath/setup
