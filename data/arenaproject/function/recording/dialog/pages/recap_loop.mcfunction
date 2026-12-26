##########################################################################
## Chiamata da arenaproject:recording/dialog/pages/recap e da sé stessa ##
## Esecutore: il giocatore                                              ##
## Giocatore loop.list[0]: un testo per i danni e uno per le cure       ##
##########################################################################

# Danni
function arenaproject:recording/dialog/pages/recap_damage with storage arenaproject:recording_view loop.list[0]
execute if data storage arenaproject:recording_view loop.list[0].killer.who run function arenaproject:recording/dialog/pages/recap_killer with storage arenaproject:recording_view loop.list[0].killer
execute if data storage arenaproject:recording_view loop.list[0].killer{ring:1b} run data modify storage arenaproject:recording_view line append value {text:"\nUcciso dal ",color:"gray",extra:[{text:"Danno Anello",color:"white"}]}
data modify storage arenaproject:recording_view loop.rows set from storage arenaproject:recording_view loop.list[0].hits
execute if data storage arenaproject:recording_view loop.rows[0] run function arenaproject:recording/dialog/pages/recap_rows
data modify storage arenaproject:recording_view dialog.body append value {type:"minecraft:plain_message",width:300,contents:[]}
data modify storage arenaproject:recording_view dialog.body[-1].contents set from storage arenaproject:recording_view line

# Cure
function arenaproject:recording/dialog/pages/recap_heal with storage arenaproject:recording_view loop.list[0]
data modify storage arenaproject:recording_view loop.rows set from storage arenaproject:recording_view loop.list[0].heals
execute if data storage arenaproject:recording_view loop.rows[0] run function arenaproject:recording/dialog/pages/recap_rows
data modify storage arenaproject:recording_view dialog.body append value {type:"minecraft:plain_message",width:300,contents:[]}
data modify storage arenaproject:recording_view dialog.body[-1].contents set from storage arenaproject:recording_view line

data remove storage arenaproject:recording_view loop.list[0]
execute if data storage arenaproject:recording_view loop.list[0] run function arenaproject:recording/dialog/pages/recap_loop
