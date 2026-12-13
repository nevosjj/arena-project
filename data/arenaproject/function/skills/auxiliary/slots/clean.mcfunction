##########################################################################
## Chiamata da arenaproject:skills/auxiliary/slots/fix || sword/give || ##
## arenaproject:skills/activations/flow/unavailable ||                  ##
## arenaproject:skills/restore/item_info                                ##
## Esecutore: il giocatore | Macro: slot (0-3), type                    ##
## Toglie l'oggetto di quel tipo, pronto o vetro, ovunque               ##
## sia nel suo inventario: non restano mai doppioni                     ##
##########################################################################

$clear @s *[custom_data~{skill:{$(type):1b}}|custom_data~{ap_slot:$(slot)}]
