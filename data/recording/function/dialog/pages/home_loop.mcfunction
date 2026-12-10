############################################################
## Chiamata da recording:dialog/pages/home e da sé stessa ##
## Macro: nevlobby:recording_view loop (i)                ##
## Pulsante dello slot i se c'è una partita (match_id),   ##
## poi slot precedente ((i + 6) % 7), 7 volte             ##
############################################################

$execute if data storage nevlobby:records elements[$(i)].match_id run function recording:dialog/pages/home_button with storage nevlobby:recording_view loop
data modify storage nevlobby:recording_view loop.i set compute default integer recording:dialog/home/prev
data modify storage nevlobby:recording_view loop.k set compute default integer recording:dialog/loop/next_k
execute unless data storage nevlobby:recording_view loop{k:7} run function recording:dialog/pages/home_loop with storage nevlobby:recording_view loop
