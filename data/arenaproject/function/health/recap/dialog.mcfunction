###################################################
## Chiamata da arenaproject:health/recap/show    ##
## Macro: arenaproject:recap data (total, count) ##
###################################################

$data modify storage arenaproject:recap dialog set value {type:"minecraft:notice",title:[{text:"ʀɪᴇᴘɪʟᴏɢᴏ ",color:"gray"},{text:"ᴅᴇʟʟᴀ ᴍᴏʀᴛᴇ",color:"red",bold:true}],body:[{type:"minecraft:plain_message",width:300,contents:[{text:""},{text:"\nDanni subiti nel round: ",color:"gray"},{text:"$(total)",color:"red"},{text:" · Colpi: ",color:"gray"},{text:"$(count)",color:"white"}]}],pause:false,after_action:"close",action:{label:{text:"Chiudi",color:"gray"},width:150}}
