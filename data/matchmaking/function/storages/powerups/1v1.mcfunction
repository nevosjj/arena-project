##########################################################################
## Chiamata da matchmaking:1v1/start                                    ##
## Imposta i tempi e la lista dei potenziamenti in                      ##
## match_data:1v1 list.1v1. Chiamata DOPO storages/modes/1v1.           ##
## powerupTimer   secondi tra un potenziamento e la comparsa del dopo   ##
## powerupWarning secondi di anteprima (conto alla rovescia negli       ##
##                ultimi 3)                                             ##
## powerupRadius  raggio della zona del potenziamento (anteprima)       ##
## Per tipo: name (ID interno), displayName e color (testi), glowColor  ##
## (contorno della zona, RGB intero), enabled, poi i parametri usati    ##
## come macro in match:events/powerup/types/*.                          ##
##########################################################################

data modify storage match_data:1v1 list.1v1.powerupTimer set value 40
data modify storage match_data:1v1 list.1v1.powerupWarning set value 10
data modify storage match_data:1v1 list.1v1.powerupRadius set value 3
data modify storage match_data:1v1 list.1v1.powerups set value [\
    {name:"heal",displayName:"Cura",color:"green",glowColor:5635925,enabled:true,power:250},\
    {name:"berserk",displayName:"Furia",color:"dark_red",glowColor:11141120,enabled:true,duration:140,bonus:20},\
]
