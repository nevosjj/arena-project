################################################################
## Chiamata da arenaproject:recording/dialog/route            ##
## Esecutore: il giocatore (score ap.temp)                    ##
## Round r = nevlobby.rec - 400: danni subiti e cure ricevute ##
## da ogni giocatore, uno sotto l'altro                       ##
################################################################

# Round
scoreboard players operation @s ap.temp = @s nevlobby.rec
scoreboard players remove @s ap.temp 400
execute store result storage arenaproject:recording_view args.r int 1.0 run scoreboard players get @s ap.temp
data remove storage arenaproject:recording_view round
function arenaproject:recording/dialog/pages/round_load with storage arenaproject:recording_view args
execute unless data storage arenaproject:recording_view round.recap[0] run return run function arenaproject:recording/dialog/pages/timeline

# Indietro: la pagina del round (300+r)
function arenaproject:recording/dialog/base/notice
scoreboard players add @s ap.temp 300
execute store result storage arenaproject:recording_view args.code int 1 run scoreboard players get @s ap.temp
data modify storage arenaproject:recording_view button set value {action:{command:""}}
function arenaproject:recording/dialog/button_command with storage arenaproject:recording_view args
data modify storage arenaproject:recording_view dialog.action.action.command set from storage arenaproject:recording_view button.action.command

function arenaproject:recording/dialog/text/number with storage arenaproject:recording_view round
data modify storage arenaproject:recording_view dialog.title set value [{text:"ʀᴏᴜɴᴅ ",color:"gray"},{text:"",color:"gold",bold:true},{text:" · ",color:"dark_gray"},{text:"ᴅᴀɴɴɪ ᴇ ᴄᴜʀᴇ",color:"red",bold:true}]
data modify storage arenaproject:recording_view dialog.title[1].text set from storage arenaproject:recording_view str

data modify storage arenaproject:recording_view loop set value {}
data modify storage arenaproject:recording_view loop.list set from storage arenaproject:recording_view round.recap
function arenaproject:recording/dialog/pages/recap_loop

function arenaproject:recording/dialog/show with storage arenaproject:recording_view
