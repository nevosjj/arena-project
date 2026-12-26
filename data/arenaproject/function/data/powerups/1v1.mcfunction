##################################################################################
## Chiamata da arenaproject:lobby/setup/data (macro sulla modalità)             ##
## || arenaproject:data/powerups/2v2                                            ##
## Imposta i tempi e la lista dei potenziamenti in                              ##
## arenaproject:match_data mode. Chiamata DOPO arenaproject:data/modes/1v1.     ##
## powerupTimer   secondi tra un potenziamento e la comparsa del dopo           ##
## powerupWarning secondi di anteprima (conto alla rovescia negli               ##
##                ultimi 3)                                                     ##
## powerupDuration secondi in campo prima di sparire                            ##
## powerupSize    lato della zona del potenziamento (anteprima)                 ##
## Per tipo: name (ID interno), displayName, smallName (maiuscoletto, sidebar e ##
## titoli) e color (testi), glowColor                                           ##
## (contorno della zona, RGB intero), liquid (blocco dentro la pozione), dust e ##
## dustTo (colori dei cerchi), enabled, poi i parametri usati                   ##
## come macro in arenaproject:powerup/types/*.                                  ##
##################################################################################

data modify storage arenaproject:match_data mode.powerupTimer set value 40
data modify storage arenaproject:match_data mode.powerupWarning set value 10
data modify storage arenaproject:match_data mode.powerupDuration set value 10
data modify storage arenaproject:match_data mode.powerupSize set value 3
data modify storage arenaproject:match_data mode.powerups set value [\
    {name:"heal",displayName:"Pozione del Ringiovanimento",smallName:"ʀɪɴɢɪᴏᴠᴀɴɪᴍᴇɴᴛᴏ",color:"green",glowColor:5635925,liquid:"lime_concrete",dust:"[0.33,1.0,0.33]",dustTo:"[0.85,1.0,0.55]",enabled:true,power:100,barrier:50,barrierDuration:140},\
    {name:"berserk",displayName:"Pozione della Furia",smallName:"ꜰᴜʀɪᴀ",color:"dark_red",glowColor:11141120,liquid:"red_concrete",dust:"[0.75,0.05,0.1]",dustTo:"[1.0,0.45,0.1]",enabled:true,duration:140,bonus:20},\
    {name:"ice",displayName:"Pozione del Ghiaccio",smallName:"ɢʜɪᴀᴄᴄɪᴏ",color:"aqua",glowColor:5636095,liquid:"light_blue_concrete",dust:"[0.35,0.85,1.0]",dustTo:"[1.0,1.0,1.0]",enabled:true,duration:140,slow:40,weakness:20,hitDuration:40},\
]
