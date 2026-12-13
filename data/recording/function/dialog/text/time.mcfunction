##########################################################
## Chiamata da recording:dialog/pages/*                 ##
## Esecutore: il giocatore (score ap.temp)              ##
## Macro: un compound con m e s                         ##
## Scrive "m:ss" in arenaproject:recording_view time    ##
##########################################################

$scoreboard players set @s ap.temp $(s)
$execute if score @s ap.temp matches ..9 run return run data modify storage arenaproject:recording_view time set value "$(m):0$(s)"
$data modify storage arenaproject:recording_view time set value "$(m):$(s)"
