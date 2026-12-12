############################################################
## Chiamata da recording:dialog/pages/*                   ##
## Macro: un compound con n                               ##
## Scrive n come testo in arenaproject:recording_view str ##
############################################################

$data modify storage arenaproject:recording_view str set value "$(n)"
