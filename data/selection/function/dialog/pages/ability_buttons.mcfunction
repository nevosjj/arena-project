##########################################################
## Chiamata da selection:dialog/pages/ability           ##
## Macro: selection:view type (confirmCode, code)       ##
## Comandi di Conferma e Indietro                       ##
##########################################################

$data modify storage selection:view dialog.yes.action.command set value "/trigger selection.nav set $(confirmCode)"
$data modify storage selection:view dialog.no.action.command set value "/trigger selection.nav set $(code)"
