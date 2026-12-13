################################################################################################
## Chiamata dagli step dei raycast (es. arenaproject:skills/list/utility/end_teleport/step)   ##
## Uso: execute positioned <piedi> if function arenaproject:skills/auxiliary/hitbox_check ... ##
## Ritorna 1 se la hitbox di un giocatore (0.6 x 1.8) con i piedi nella posizione             ##
## tocca un blocco solido (non in #arenaproject:skills/raycast). Ritorna fail altrimenti.     ##
## Controlla i 4 spigoli verticali a piedi, metà altezza e testa.                             ##
################################################################################################

# Piedi
execute unless block ~0.299 ~ ~0.299 #arenaproject:skills/raycast run return 1
execute unless block ~-0.299 ~ ~0.299 #arenaproject:skills/raycast run return 1
execute unless block ~0.299 ~ ~-0.299 #arenaproject:skills/raycast run return 1
execute unless block ~-0.299 ~ ~-0.299 #arenaproject:skills/raycast run return 1

# Metà altezza
execute unless block ~0.299 ~0.9 ~0.299 #arenaproject:skills/raycast run return 1
execute unless block ~-0.299 ~0.9 ~0.299 #arenaproject:skills/raycast run return 1
execute unless block ~0.299 ~0.9 ~-0.299 #arenaproject:skills/raycast run return 1
execute unless block ~-0.299 ~0.9 ~-0.299 #arenaproject:skills/raycast run return 1

# Testa
execute unless block ~0.299 ~1.799 ~0.299 #arenaproject:skills/raycast run return 1
execute unless block ~-0.299 ~1.799 ~0.299 #arenaproject:skills/raycast run return 1
execute unless block ~0.299 ~1.799 ~-0.299 #arenaproject:skills/raycast run return 1
execute unless block ~-0.299 ~1.799 ~-0.299 #arenaproject:skills/raycast run return 1

return fail
