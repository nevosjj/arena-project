########################################################
## Chiamata da arenaproject:admin/execution/menu_loop ##
## Macro: una scelta del catalogo (id, name)          ##
## Pulsante dell'anteprima in arenaproject:admin page ##
########################################################

$data modify storage arenaproject:admin page.actions append value {label:{text:"$(name)",color:"light_purple"},tooltip:{text:"Anteprima di $(name) davanti a te. Nessuno muore: si ripete quanto vuoi, anche in lobby"},width:150,action:{type:"minecraft:run_command",command:'/function arenaproject:admin/execution/preview {id:"$(id)"}'}}
