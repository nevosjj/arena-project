## La funzione estrae le informazioni dell'abilità per metterla nell'oggetto dell'abilità ristorata

# Immagazzina nello storage temporaneo gli ID giocatore
execute store result storage arenaproject:game_memory temporary.restore.ID int 1 run scoreboard players get @s ap.ID

# Chiamata di estrazione iniziale per capire indice abilità
function arenaproject:skills/restore/extract with storage arenaproject:game_memory temporary.restore

# Prendi le informazioni
function arenaproject:skills/restore/item_info with storage arenaproject:game_memory temporary.restore

# Feedback
function arenaproject:skills/restore/notify with storage arenaproject:game_memory temporary.restore