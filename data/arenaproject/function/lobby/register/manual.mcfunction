######################################################################################################
## Chiamata da arenaproject:lobby/register                                                          ##
## Manuale di Arena (NPC Informazioni della lobby), nell'ultima voce del registro (quella di Arena) ##
## La lobby disegna tutto da qui. Sezione: name, description, entries.                              ##
## Scheda: name, color, kind (categoria), icon, item, summary,                                      ##
## description [testi, o {sub:"…"} per un sottopunto], stats [{label, value}],                      ##
## terms [{name, color, text}] (un elenco di "Nome: testo", col nome colorato),                     ##
## cost, text [frasi], details [voci] (pezzi di testo già colorati, come in docs/selection.txt:     ##
## cost sta al posto di summary, details si apre con un pulsante),                                  ##
## entries (altre schede raccolte in questa, un solo livello).                                      ##
## Solo name, color e summary sono obbligatori.                                                     ##
## Con entries e senza description la scheda è una scelta di menu (es. i tipi di abilità).          ##
## Ogni scheda è un pulsante                                                                        ##
## item: solo se è lo stesso oggetto di icon. Se manca, accanto al riassunto va icon                ##
######################################################################################################

data modify storage nevlobby:games list[-1].manual set value {sections:[\
    {name:"Abilità", description:"Le abilità che puoi scegliere a inizio partita.", entries:[]},\
    {name:"Effetti", description:"Cosa può succedere a un giocatore durante la partita.", entries:[]},\
    {name:"Meccaniche", description:"Le regole standard della partita.", entries:[]}\
]}

# Abilità: i testi sono quelli della partita (arenaproject:data/abilities/*), colori e icone quelli
# della selezione (arenaproject:data/selection_types: se servono, i dialog li ricaricano da soli)
# Lo stesso giro riempie anche il catalogo delle scelte (pick rate e win rate: un gruppo per tipo)
data modify storage nevlobby:games list[-1].picks_catalog set value {groups:[]}
function arenaproject:data/selection_types
function arenaproject:lobby/register/manual/type {id:"offensive",name:"Offensive",kind:"Abilità offensiva",summary:"Infliggono danni. Si usano spendendo XP"}
function arenaproject:lobby/register/manual/type {id:"utility",name:"Controllo",kind:"Abilità di controllo",summary:"Ti aiutano a muoverti e a ostacolare i nemici"}
function arenaproject:lobby/register/manual/type {id:"support",name:"Supporto",kind:"Abilità di supporto",summary:"Ti curano o ti proteggono"}
function arenaproject:lobby/register/manual/type {id:"ultimate",name:"Supreme",kind:"Abilità suprema",summary:"Molto potenti. Si usano una volta per round"}
data remove storage arenaproject:selection types

function arenaproject:lobby/register/manual/effects
function arenaproject:lobby/register/manual/mechanics
function arenaproject:lobby/register/manual/powerups
