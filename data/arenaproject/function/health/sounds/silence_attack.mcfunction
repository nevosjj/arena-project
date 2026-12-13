######################################################################
## Chiamata da arenaproject:root/ticks/main (tag hit.silence)       ##
## Esecutore: la vittima di un colpo corpo a corpo                  ##
## Toglie i suoni d'attacco vanilla (debole, critico,               ##
## normale). Il gioco li fa partire dopo l'advancement              ##
## arenaproject:health/attack, quindi si fermano al tick successivo ##
######################################################################

tag @s remove hit.silence
stopsound @a player entity.player.attack.weak
stopsound @a player entity.player.attack.crit
stopsound @a player entity.player.attack.strong
