#########################################################################
## Chiamata dalle funzioni preview delle abilità (es.                  ##
## arenaproject:skills/list/utility/end_teleport/arrive)               ##
## Esecutore: il giocatore, l'unico che la vede                        ##
## Posizione: i piedi nel punto d'arrivo                               ##
## Cerchio viola e tre punti all'altezza di gambe, busto e testa.      ##
## Rosso se l'arrivo è a meno di un blocco: la strada è bloccata       ##
#########################################################################

# Bloccato: solo il cerchio, rosso
execute if entity @s[distance=..1] run return run function arenaproject:skills/auxiliary/destination_preview/blocked

# Cerchio
execute rotated 0 0 run particle dust{color:[0.75,0.25,1.0],scale:0.7} ^ ^0.1 ^0.5 0 0 0 0 1 force @s
execute rotated 45 0 run particle dust{color:[0.75,0.25,1.0],scale:0.7} ^ ^0.1 ^0.5 0 0 0 0 1 force @s
execute rotated 90 0 run particle dust{color:[0.75,0.25,1.0],scale:0.7} ^ ^0.1 ^0.5 0 0 0 0 1 force @s
execute rotated 135 0 run particle dust{color:[0.75,0.25,1.0],scale:0.7} ^ ^0.1 ^0.5 0 0 0 0 1 force @s
execute rotated 180 0 run particle dust{color:[0.75,0.25,1.0],scale:0.7} ^ ^0.1 ^0.5 0 0 0 0 1 force @s
execute rotated 225 0 run particle dust{color:[0.75,0.25,1.0],scale:0.7} ^ ^0.1 ^0.5 0 0 0 0 1 force @s
execute rotated 270 0 run particle dust{color:[0.75,0.25,1.0],scale:0.7} ^ ^0.1 ^0.5 0 0 0 0 1 force @s
execute rotated 315 0 run particle dust{color:[0.75,0.25,1.0],scale:0.7} ^ ^0.1 ^0.5 0 0 0 0 1 force @s

# Sagoma
particle dust{color:[0.85,0.55,1.0],scale:0.6} ~ ~0.6 ~ 0 0 0 0 1 force @s
particle dust{color:[0.85,0.55,1.0],scale:0.6} ~ ~1.1 ~ 0 0 0 0 1 force @s
particle dust{color:[0.85,0.55,1.0],scale:0.6} ~ ~1.6 ~ 0 0 0 0 1 force @s
