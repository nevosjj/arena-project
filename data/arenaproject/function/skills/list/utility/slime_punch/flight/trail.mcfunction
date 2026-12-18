##########################################################################
## Chiamata da arenaproject:skills/list/utility/slime_punch/flight/step ##
## Posizione: la vittima | Rotazione: la direzione del volo             ##
## Scia verde e nuvole dietro chi vola. Nessun suono                    ##
##########################################################################

particle dust_color_transition{from_color:[0.36,0.72,0.28],to_color:[0.75,0.95,0.65],scale:1.8} ~ ~0.9 ~ 0.2 0.35 0.2 0 4 force
particle dust_color_transition{from_color:[0.36,0.72,0.28],to_color:[0.75,0.95,0.65],scale:1.8} ^ ^0.9 ^-0.5 0.2 0.35 0.2 0 4 force
particle item_slime ^ ^0.9 ^-0.3 0.2 0.35 0.2 0 3 force
particle cloud ^ ^0.6 ^-0.5 0.12 0.2 0.12 0.01 1 force
