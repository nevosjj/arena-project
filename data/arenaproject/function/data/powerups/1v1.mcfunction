######################################################################################
## Chiamata da arenaproject:lobby/setup                                             ##
## Imposta i tempi e la lista dei potenziamenti in                                  ##
## arenaproject:match_data/1v1 list.1v1. Chiamata DOPO arenaproject:data/modes/1v1. ##
## powerupTimer   secondi tra un potenziamento e la comparsa del dopo               ##
## powerupWarning secondi di anteprima (conto alla rovescia negli                   ##
##                ultimi 3)                                                         ##
## powerupSize    lato della zona del potenziamento (anteprima)                     ##
## Per tipo: name (ID interno), displayName, smallName (maiuscoletto, sidebar e     ##
## titoli) e color (testi), glowColor                                               ##
## (contorno della zona, RGB intero), enabled, poi i parametri usati                ##
## come macro in arenaproject:powerup/types/*.                                      ##
######################################################################################

data modify storage arenaproject:match_data/1v1 list.1v1.powerupTimer set value 40
data modify storage arenaproject:match_data/1v1 list.1v1.powerupWarning set value 10
data modify storage arenaproject:match_data/1v1 list.1v1.powerupSize set value 3
data modify storage arenaproject:match_data/1v1 list.1v1.powerups set value [\
    {name:"heal",displayName:"Ringiovanimento",smallName:"ʀɪɴɢɪᴏᴠᴀɴɪᴍᴇɴᴛᴏ",color:"green",glowColor:5635925,enabled:true,power:200,barrier:100,barrierDuration:140},\
    {name:"berserk",displayName:"Furia",smallName:"ꜰᴜʀɪᴀ",color:"dark_red",glowColor:11141120,enabled:true,duration:140,bonus:20},\
]
