##########################################################
## Chiamata da recording:dialog/pages/*                 ##
## Macro: un compound con n                             ##
## Scrive n come testo in nevlobby:recording_view str   ##
##########################################################

$data modify storage nevlobby:recording_view str set value "$(n)"
