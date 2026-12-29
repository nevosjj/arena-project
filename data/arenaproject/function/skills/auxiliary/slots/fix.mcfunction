###################################################################################
## Chiamata da arenaproject:skills/auxiliary/slots/check ||                      ##
## arenaproject:effects/{stun,disarm}/end || arenaproject:skills/cooldowns/glass ##
## Esecutore: il giocatore | Macro: slot (0-3), type                             ##
## Toglie l'oggetto da dove è finito (inventario, mano                           ##
## sinistra, cursore, a terra) e rimette la copia                                ##
###################################################################################

# Via l'originale
$function arenaproject:skills/auxiliary/slots/clean {slot:$(slot),type:"$(type)"}
$execute at @s as @e[type=item,distance=..16] if items entity @s contents *[custom_data~{skill:{$(type):1b}}|custom_data~{ap_slot:$(slot)}] run kill @s

# Copia
$item replace entity @s hotbar.$(slot) from entity @s enderchest.1$(slot)
