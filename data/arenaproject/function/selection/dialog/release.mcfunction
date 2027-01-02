######################################################################
## Chiamata da arenaproject:selection/dialog/route || close || done ##
## || after_pick || confirm || pages/ability                        ##
## || arenaproject:selection/phase/stop                             ##
## Esecutore: il giocatore                                          ##
## Chiude il dialog e libera il client in attesa:                   ##
## dialog clear da solo non chiude la schermata di                  ##
## attesa (wait_for_response), dialog show sì. Prima                ##
## un dialog vuoto la sostituisce, poi clear lo chiude              ##
######################################################################

dialog show @s {type:"minecraft:notice",title:"",pause:false}
dialog clear @s
function arenaproject:selection/panel/close
