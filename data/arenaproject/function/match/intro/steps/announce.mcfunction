##########################################################
## Chiamata da arenaproject:match/intro/tick (announce) ##
## Title vuoto, subtitle "Ecco gli sfidanti..." (in     ##
## maiuscoletto, sfumatura rossa) e fanfara             ##
## (arenaproject:match/intro/sounds/fanfare) a chi è    ##
## sullo stand (giocatori e spettatori)                 ##
##########################################################

data modify storage arenaproject:stand intro.step set value 1

title @a[tag=in_game] times 5 50 10
title @a[tag=ap.spectator,gamemode=spectator] times 5 50 10
title @a[tag=in_game] subtitle {text:"",extra:[{color:"#731111",text:"ᴇ"},{color:"#7D1E1C",text:"ᴄ"},{color:"#872B27",text:"ᴄ"},{color:"#923831",text:"ᴏ "},{color:"#9C453C",text:"ɢ"},{color:"#A65347",text:"ʟ"},{color:"#B06052",text:"ɪ "},{color:"#BB6D5C",text:"ꜱ"},{color:"#C57A67",text:"ꜰ"},{color:"#CF8772",text:"ɪ"},{color:"#C57A67",text:"ᴅ"},{color:"#BB6D5C",text:"ᴀ"},{color:"#B06052",text:"ɴ"},{color:"#A65347",text:"ᴛ"},{color:"#9C453C",text:"ɪ"},{color:"#923831",text:"."},{color:"#872B27",text:"."},{color:"#731111",text:"."}]}
title @a[tag=ap.spectator,gamemode=spectator] subtitle {text:"",extra:[{color:"#731111",text:"ᴇ"},{color:"#7D1E1C",text:"ᴄ"},{color:"#872B27",text:"ᴄ"},{color:"#923831",text:"ᴏ "},{color:"#9C453C",text:"ɢ"},{color:"#A65347",text:"ʟ"},{color:"#B06052",text:"ɪ "},{color:"#BB6D5C",text:"ꜱ"},{color:"#C57A67",text:"ꜰ"},{color:"#CF8772",text:"ɪ"},{color:"#C57A67",text:"ᴅ"},{color:"#BB6D5C",text:"ᴀ"},{color:"#B06052",text:"ɴ"},{color:"#A65347",text:"ᴛ"},{color:"#9C453C",text:"ɪ"},{color:"#923831",text:"."},{color:"#872B27",text:"."},{color:"#731111",text:"."}]}
title @a[tag=in_game] title ""
title @a[tag=ap.spectator,gamemode=spectator] title ""

# Fanfara: parte al prossimo tick (arenaproject:match/intro/tick la fa avanzare)
scoreboard players set @a[tag=in_game] ap.melody.intro 0
scoreboard players set @a[tag=ap.spectator,gamemode=spectator] ap.melody.intro 0
