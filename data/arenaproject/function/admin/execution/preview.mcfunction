#############################################################
## Chiamata da arenaproject:admin/execution/menu (dialog)  ##
## /function arenaproject:admin/execution/preview {id:"…"} ##
## Esecutore e posizione: l'admin | Macro: id (catalogo)   ##
## Anteprima di un giustiziamento a 3 blocchi davanti:     ##
## lo start gira come l'admin (sua testa, suo cappello)    ##
## e l'admin è anche chi uccide (death.killer: la testa    ##
## vola via da lui, il palloncino gli arriva in faccia).   ##
## Niente timer del round: nessuno muore.                  ##
## Ad arena libera gli attori li muove admin/execution/    ##
## tick (da tick/main) per 10 secondi, poi li toglie       ##
#############################################################

$execute unless data storage arenaproject:cosmetics catalog[{id:"execution"}].choices[{id:"$(id)"}] run return run tellraw @s [{"text":"ᴀᴅᴍɪɴ","color":"dark_red","bold":true},{"text":" > ","color":"dark_gray","bold":false},{"text":"Giustiziamento inesistente: $(id).","color":"gray","bold":false}]

tag @s add death.killer
$execute rotated ~ 0 positioned ^ ^ ^3 run function arenaproject:animation/deaths/$(id)/start
tag @s remove death.killer

# Arena libera: orologio dell'anteprima (riparte a ogni anteprima)
execute if data storage arenaproject:lobby {active:1b} run return 1
data modify storage arenaproject:admin preview set value 1b
stopwatch remove arenaproject:admin/preview
stopwatch create arenaproject:admin/preview
