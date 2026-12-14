##########################################################
## Chiamata da arenaproject:lobby/register              ##
## Manuale di Arena (NPC Informazioni della lobby),     ##
## nell'ultima voce del registro (quella di Arena)      ##
## La lobby disegna tutto da qui. Sezione: name,        ##
## description, lines (spiegazione sopra i pulsanti),   ##
## columns (colonne di pulsanti, se manca 1), entries.  ##
## Scheda: name, color, kind (categoria),               ##
## icon, item, summary, description [testi],            ##
## stats [{label, value}]. Solo name, color, icon e     ##
## summary sono obbligatori                             ##
##########################################################

data modify storage nevlobby:games list[-1].manual set value {sections:[\
    {name:"Abilità", description:"Rosso: offensive. Giallo: controllo. Verde: supporto. Oro: supreme.", columns:2, entries:[]},\
    {name:"Effetti", description:"Cosa può succedere a un giocatore durante la partita.", entries:[]},\
    {name:"Power-up", description:"Potenziamenti che compaiono sulla mappa durante il round.", entries:[],\
        lines:[\
            "Ne compare uno alla volta, di tipo casuale, in uno dei punti della mappa",\
            "Il primo arriva dopo 40 secondi, i successivi 40 secondi dopo che il precedente è stato preso o è sparito",\
            "10 secondi prima vengono annunciati il tipo e il punto",\
            "Lo prende chi ci passa sopra per primo, e l'effetto è immediato",\
            "Se nessuno lo prende, sparisce dopo 5 secondi",\
            "In overtime non ne compaiono altri"\
        ]},\
    {name:"Meccaniche", description:"Le regole della partita: round, XP, combo, overtime e altro.", entries:[],\
        lines:[\
            "Nelle stanze custom il master può cambiare alcuni di questi valori"\
        ]}\
]}

# Abilità: i testi sono quelli della partita (arenaproject:data/abilities/*)
function arenaproject:lobby/register/manual/type {id:"offensive",color:"red",kind:"Abilità offensiva"}
function arenaproject:lobby/register/manual/type {id:"utility",color:"yellow",kind:"Abilità di controllo"}
function arenaproject:lobby/register/manual/type {id:"support",color:"green",kind:"Abilità di supporto"}
# Supreme: scritte a parte, finché quelle della partita non sono pronte
function arenaproject:lobby/register/manual/ultimates

function arenaproject:lobby/register/manual/effects
function arenaproject:lobby/register/manual/powerups
function arenaproject:lobby/register/manual/mechanics
