##################################################################
## Chiamata da phoenix_egg/path e da sé stessa                  ##
## Esecutore: il marker (lancio) o il giocatore (anteprima)     ##
## Posizione: i piedi di chi rinascerà | Rotazione: orizzontale ##
## Score ap.raycast = passi rimasti. Avanza di 1/3 di blocco se ##
## lì ci sta un giocatore, salendo i gradini fino a 1 blocco.   ##
## Muro più alto, o gittata finita: arrivo. Viaggia solo la     ##
## posizione (come end_teleport/travel)                         ##
##################################################################

# Gittata esaurita
execute if score @s ap.raycast matches ..0 run return run function arenaproject:skills/list/ultimate/phoenix_egg/arrive

# Scia (solo al lancio)
execute if entity @s[type=marker] run particle flame ~ ~1.6 ~ 0.05 0.05 0.05 0.01 1 force

scoreboard players remove @s ap.raycast 1

# Avanti
execute positioned ^ ^ ^0.333333 unless function arenaproject:skills/auxiliary/hitbox_check run return run function arenaproject:skills/list/ultimate/phoenix_egg/travel

# Gradino: su (se c'è spazio sopra la testa), poi avanti
execute positioned ~ ~0.5 ~ unless function arenaproject:skills/auxiliary/hitbox_check positioned ^ ^ ^0.333333 unless function arenaproject:skills/auxiliary/hitbox_check run return run function arenaproject:skills/list/ultimate/phoenix_egg/travel
execute positioned ~ ~1 ~ unless function arenaproject:skills/auxiliary/hitbox_check positioned ^ ^ ^0.333333 unless function arenaproject:skills/auxiliary/hitbox_check run return run function arenaproject:skills/list/ultimate/phoenix_egg/travel

# Muro
function arenaproject:skills/list/ultimate/phoenix_egg/arrive
