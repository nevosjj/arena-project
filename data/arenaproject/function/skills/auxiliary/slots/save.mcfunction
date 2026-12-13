##############################################################
## Chiamata da arenaproject:skills/auxiliary/sword/give ||  ##
## arenaproject:skills/activations/flow/unavailable ||      ##
## arenaproject:skills/restore/item_info                    ##
## Esecutore: il giocatore | Macro: slot (0-3)              ##
## Copia l'oggetto appena dato nell'ender chest, slot 10-13 ##
## (lo slot 0 serve per i nomi: */player_name)              ##
##############################################################

$item replace entity @s enderchest.1$(slot) from entity @s hotbar.$(slot)
