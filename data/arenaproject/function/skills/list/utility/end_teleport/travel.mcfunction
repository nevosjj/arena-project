################################################################################
## Chiamata da arenaproject:skills/list/utility/end_teleport/path e da sé     ##
## stessa                                                                     ##
## Esecutore: il marker (lancio) o il giocatore (anteprima)                   ##
## Posizione: i piedi del giocatore nel punto del percorso                    ##
## Score ap.raycast = passi rimasti. Avanza di 1/3 di blocco nel primo modo   ##
## in cui il giocatore ci sta: lungo lo sguardo, in orizzontale, salendo di   ##
## mezzo blocco o di uno. Muro da 2 blocchi in su, o gittata finita: arrivo.  ##
## Non sposta nessuno, viaggia solo la posizione.                             ##
################################################################################

# Gittata esaurita
execute if score @s ap.raycast matches ..0 run return run function arenaproject:skills/list/utility/end_teleport/arrive

# Scia (solo al lancio)
execute if entity @s[type=marker] run particle smoke ~ ~1 ~ 0 0.8 0 0 3 force

scoreboard players remove @s ap.raycast 1

# Lungo lo sguardo
execute positioned ^ ^ ^0.333333 unless function arenaproject:skills/auxiliary/hitbox_check run return run function arenaproject:skills/list/utility/end_teleport/travel

# Chi guarda in alto (oltre 20°) vuole salire: niente scivolata
execute if entity @s[x_rotation=-90..-20.01] run return run function arenaproject:skills/list/utility/end_teleport/arrive

# In orizzontale: scivola sul pavimento (o sotto il soffitto)
execute rotated ~ 0 positioned ^ ^ ^0.333333 unless function arenaproject:skills/auxiliary/hitbox_check rotated as @s run return run function arenaproject:skills/list/utility/end_teleport/travel

# Gradino: su (se c'è spazio sopra la testa), poi avanti
execute positioned ~ ~0.5 ~ unless function arenaproject:skills/auxiliary/hitbox_check rotated ~ 0 positioned ^ ^ ^0.333333 unless function arenaproject:skills/auxiliary/hitbox_check rotated as @s run return run function arenaproject:skills/list/utility/end_teleport/travel
execute positioned ~ ~1 ~ unless function arenaproject:skills/auxiliary/hitbox_check rotated ~ 0 positioned ^ ^ ^0.333333 unless function arenaproject:skills/auxiliary/hitbox_check rotated as @s run return run function arenaproject:skills/list/utility/end_teleport/travel

# Bloccato
function arenaproject:skills/list/utility/end_teleport/arrive
