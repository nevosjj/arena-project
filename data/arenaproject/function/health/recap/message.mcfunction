################################################
## Chiamata da arenaproject:health/recap/show ##
## Macro: arenaproject:recap data (total)     ##
################################################

$data modify storage arenaproject:recap message set value [{text:"ʀɪᴇᴘɪʟᴏɢᴏ",color:"gold",bold:true},{text:" > ",color:"dark_gray",bold:false},{text:"",bold:false},{text:". Danni subiti nel round: ",color:"gray",bold:false},{text:"$(total)",color:"red",bold:false},{text:" ",bold:false},{text:"[Analisi]",color:"aqua",bold:true,hover_event:{action:"show_text",value:{text:"Chi ti ha fatto danno, con cosa e quanto",color:"gray"}},click_event:{action:"show_dialog",dialog:{}}}]
