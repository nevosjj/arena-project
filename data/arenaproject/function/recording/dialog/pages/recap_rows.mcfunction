###############################################################################
## Chiamata da arenaproject:recording/dialog/pages/recap_loop e da sé stessa ##
## Riga loop.rows[0]: icona, fonte e giocatore, poi quantità,                ##
## percentuale e, per i danni, colpi. Anello e pozioni non                   ##
## hanno un giocatore (who vuoto)                                            ##
###############################################################################

data modify storage arenaproject:recording_view loop.row set from storage arenaproject:recording_view loop.rows[0]
execute if data storage arenaproject:recording_view loop.row.count run function arenaproject:recording/dialog/pages/recap_row_hit with storage arenaproject:recording_view loop.row
execute unless data storage arenaproject:recording_view loop.row.count run function arenaproject:recording/dialog/pages/recap_row_heal with storage arenaproject:recording_view loop.row
data modify storage arenaproject:recording_view line[-1].extra[0] set from storage arenaproject:recording_view loop.row.icon
execute if data storage arenaproject:recording_view loop.row{who:""} run data modify storage arenaproject:recording_view line[-1].extra[3].text set value ""

data remove storage arenaproject:recording_view loop.rows[0]
execute if data storage arenaproject:recording_view loop.rows[0] run function arenaproject:recording/dialog/pages/recap_rows
