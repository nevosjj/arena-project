###############################################################################
## Chiamata da arenaproject:health/recap/rows                                ##
## Macro: arenaproject:recap pick (who, what, damage, count, percent, color) ##
## Riga: icona, fonte e giocatore, poi danno, percentuale e colpi.           ##
## L'anello non ha un giocatore (who vuoto)                                  ##
###############################################################################

$data modify storage arenaproject:recap dialog.body append value {type:"minecraft:plain_message",width:300,contents:[{text:""},{text:""},{text:" "},{text:"$(what)",color:"$(color)"},{text:" di ",color:"gray"},{text:"$(who)",color:"white"},{text:"\n"},{text:"$(damage)",color:"red"},{text:" danni · $(percent)% · colpi: $(count)",color:"gray"}]}
data modify storage arenaproject:recap dialog.body[-1].contents[1] set from storage arenaproject:recap pick.icon
execute if data storage arenaproject:recap pick{who:""} run data modify storage arenaproject:recap dialog.body[-1].contents[4].text set value ""
$data remove storage arenaproject:recap data.hits[{who:"$(who)",what:"$(what)"}]
