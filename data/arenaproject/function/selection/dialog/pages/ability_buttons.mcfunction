#############################################################
## Chiamata da arenaproject:selection/dialog/pages/ability ##
## Macro: arenaproject:selection view.type                 ##
## (confirmCode, code)                                     ##
## Comandi di Conferma e Indietro                          ##
#############################################################

$data modify storage arenaproject:selection view.dialog.yes.action.command set value "/trigger ap.selection.nav set $(confirmCode)"
$data modify storage arenaproject:selection view.dialog.no.action.command set value "/trigger ap.selection.nav set $(code)"
