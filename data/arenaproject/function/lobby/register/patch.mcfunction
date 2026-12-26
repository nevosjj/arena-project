##########################################################
## Chiamata da arenaproject:lobby/register              ##
## Patch notes di Arena (NPC Informazioni della lobby), ##
## nell'ultima voce del registro (quella di Arena)      ##
## patches: un elemento per aggiornamento, dal più      ##
## recente. update: id dell'aggiornamento; nome e       ##
## versione li tiene la lobby (nevlobby:load/patch)     ##
## lines: un testo per riga,                            ##
## per esempio lines:["Prima riga","Seconda riga"].     ##
## Al posto di un testo, nome con i suoi cambiamenti:   ##
## {name:"…",changes:[{type:"nerf",text:"…"}]}          ##
## type: nerf | buff | rework | removed | new           ##
## (senza type: solo il testo)                          ##
## note (facoltativa, accanto a name): commento sotto i ##
## cambiamenti, con "Note dello sviluppatore: " davanti ##
## Cambiamento su una riga sola: {name, type, text},    ##
## si legge "ETICHETTA nome: testo"                     ##
## Titolo in oro tra le righe: {title:"…"}              ##
## Le sezioni senza righe non si vedono; senza nessuna  ##
## riga Arena non compare in quell'aggiornamento        ##
##########################################################

data modify storage nevlobby:games list[-1].patches set value [\
{update:"big_beasts_1_1",\
    sections:[\
        {name:"Nuovi contenuti", lines:[\
            {title:"Atmosfera"},\
            "Le partite si giocano in una dimensione tutta loro.",\
            {name:"Cieli delle mappe", type:"new", text:"ogni mappa ha il suo. Claydusk è sempre al tramonto, Oshanbridges è avvolta da una foschia marina."},\
            {name:"Cielo dell'overtime", type:"new", text:"il cielo diventa rosso e l'aria si riempie di polvere."},\
            {name:"Presentazione sotto le stelle", type:"new", text:"le squadre si presentano di notte, poi il cielo si apre sulla mappa."},\
            {name:"Cielo della vittoria", type:"new", text:"un lampo all'ultimo colpo della partita, poi il cielo diventa dorato."}\
        ]},\
        {name:"Modalità", lines:[\
            "Custom: ora puoi scegliere anche le vite, da 1 a 5."\
        ]},\
        {name:"Bilanciamento", lines:[\
            {title:"Generale"},\
            {name:"Danni puri", type:"buff", text:"ora l'overtime li aumenta. Il Danno Anello resta escluso."},\
            {name:"Anello", note:"Si creavano situazioni di imbarazzo quando due nemici restavano in zona su due piani diversi, dove non conveniva affatto attaccarsi a vicenda.", changes:[\
                {type:"rework", text:"si restringe il 50% più velocemente"},\
                {type:"rework", text:"dimensione finale 3x3 → 0x0"},\
                {type:"rework", text:"una volta chiuso, il Danno Anello diventa letale"}\
            ]},\
            {name:"Pozioni", note:"Una permanenza più lunga dà ai giocatori più tempo per prenderle in caso di ritardi.", changes:[\
                {type:"buff", text:"permanenza nell'arena 5 → 10 secondi"}\
            ]},\
            {name:"Pozione del Ringiovanimento", note:"Il nerf generale alle cure include anche il ringiovanimento.", changes:[\
                {type:"nerf", text:"cura rigenerativa 200 → 100 HP"},\
                {type:"nerf", text:"barriera 100 → 50 HP"}\
            ]},\
            {title:"Abilità"},\
            {name:"Zanne cremisi", changes:[\
                {type:"buff", text:"il danno extra colpisce anche le evocazioni, consumando una carica"},\
                {text:"Revisione visiva e sonora: le zanne si aprono in una curva ampia, a sinistra o a destra, e l'attivazione ha un suono più corto."}\
            ]},\
            {name:"Sputo di seppia", note:"Questi cambiamenti puntano a rendere lo Sputo di seppia più rapido da usare e più affidabile nella mira. La deviazione sembra un nerf, e così l'abbiamo segnata, ma da vicino dovrebbe aiutare molto a prendere i bersagli.", changes:[\
                {type:"buff", text:"gittata 6 → 8 blocchi"},\
                {type:"nerf", text:"deviazione 5° → 12°"},\
                {type:"buff", text:"tempo di carica 0,4 → 0,2 secondi"},\
                {text:"Grafica meno invasiva."}\
            ]},\
            {name:"Tornado", note:"Il costo sale per renderlo leggermente meno disponibile e non farlo spammare, la velocità serve a renderlo più dinamico.", changes:[\
                {type:"buff", text:"velocità 1 → 2 blocchi al secondo"},\
                {type:"nerf", text:"costo 75 → 80 XP"},\
                {text:"Grafica meno invasiva."}\
            ]},\
            {name:"Orda di mucche", note:"La seconda pecora nera, dopo Sputo di seppia: si evitava molto facilmente e aveva effetti molto piccoli. Dovrebbe restare sempre evitabile, ma una volta usata bisogna pensare in fretta. L'aumento della ricarica serve a compensare.", changes:[\
                {type:"nerf", text:"ricarica 36 → 40 secondi"},\
                {type:"buff", text:"mucche 5 → 7"},\
                {type:"buff", text:"danni 20 → 25 per mucca"},\
                {type:"buff", text:"crescita dopo 1,5 → 0,5 secondi"},\
                {type:"nerf", text:"velocità da piccole 2 → 1 blocco al secondo"},\
                {type:"buff", text:"velocità da adulte 6,4 → 9 blocchi al secondo"},\
                {type:"buff", text:"salgono scale, lastre e blocchi alti fino a 1 blocco invece di esplodere"},\
                {type:"nerf", text:"evocazioni nemiche: distruzione istantanea → danni doppi"},\
                {text:"Passi meno rumorosi."}\
            ]},\
            {name:"Abilità di supporto", note:"Nerf globale a ricariche e potenza delle abilità di supporto, per diminuire il TTK e legare la loro attivazione a momenti chiave più che all'istinto: finora l'overtime c'era quasi sempre.", changes:[\
                {text:"Ricariche più lunghe per tutte e cure riviste."}\
            ]},\
            {name:"Mela dorata", note:"La Mela era fin troppo forte: veniva usata ogni volta che era pronta, senza incentivi a usarla in modo intelligente. Un rework è dietro le quinte, per ora la si tiene a bada così.", changes:[\
                {type:"nerf", text:"ricarica 25 → 45 secondi"},\
                {type:"nerf", text:"cura rigenerativa 250 → 180 HP"}\
            ]},\
            {name:"Distributore rigenerativo", note:"Per design il distributore dev'essere l'abilità che cura più di tutte, perché deve punire chi lo ignora. Però le cure erano lente e rallentavano la partita in una sola zona. Ora la sua distruzione è legata ad HP normali, con una difesa extra per non farlo distruggere in un colpo, per esempio, da Respiro congelante. Il nerf al raggio aggiunge un counterplay: allontanare chi lo usa.", changes:[\
                {type:"nerf", text:"ricarica 20 → 50 secondi"},\
                {type:"nerf", text:"cura per proiettile 80 → 60 HP"},\
                {type:"rework", text:"salute 7 colpi → 60 HP, con il 50% di difesa dai danni abilità"},\
                {type:"buff", text:"uno sparo ogni 2,5 → 1,5 secondi"},\
                {type:"nerf", text:"durata 10 → 6 secondi"},\
                {type:"nerf", text:"raggio di mira 7 → 3 blocchi"}\
            ]},\
            {name:"Catena vampirica", note:"Piccolo nerf da tenere d'occhio.", changes:[\
                {type:"nerf", text:"ricarica 20 → 40 secondi"},\
                {type:"nerf", text:"raggio della catena 10 → 9 blocchi"},\
                {type:"nerf", text:"cura 50% → 40% del danno"}\
            ]},\
            {name:"Scudo osseo", note:"Un grosso cambiamento di Scudo osseo è in arrivo. Per ora mi limito a questo.", changes:[\
                {type:"nerf", text:"ricarica 30 → 36 secondi"}\
            ]},\
            {name:"Portale", note:"È l'unica abilità di supporto di movimento disponibile: la rendo più affidabile per curarsi in meno tempo, ma la ricarica va adattata.", changes:[\
                {type:"nerf", text:"ricarica 26 → 42 secondi"},\
                {type:"nerf", text:"durata 10 → 8 secondi"},\
                {type:"buff", text:"cura 20 → 30 HP per ogni secondo di apertura"}\
            ]},\
            {name:"Ragno madre", note:"Il ragno fa meno danni di quanto mi aspettassi. È in progettazione una meccanica extra, che si spera possa risolvere il problema del blocco dietro i muri.", changes:[\
                {type:"buff", text:"ricarica 75 → 70 secondi"},\
                {type:"buff", text:"danni del ragno madre 18 → 24"},\
                {type:"buff", text:"danni dei ragnetti 6 → 8"}\
            ]},\
            {name:"Uovo di fenice", note:"La ricarica diminuisce per adattarsi al nuovo TTK, prevedendo un'attivazione anticipata. Il debuff era troppo punitivo: ti rendeva fragilissimo e poco pericoloso per troppo tempo. Il nuovo piazzamento e gli HP potrebbero creare situazioni interessanti.", changes:[\
                {type:"buff", text:"ricarica 90 → 80 secondi"},\
                {type:"rework", text:"nasce 8 blocchi davanti a te e si ferma contro i muri. Tenendolo in mano vedi dove apparirà"},\
                {type:"buff", text:"Debolezza alla rinascita 80% per 7 secondi → 25% per 5 secondi"},\
                {type:"rework", text:"salute dell'uovo 18 colpi → 250 HP"},\
                {type:"buff", text:"vita alla rinascita 10% → 15% (300 HP)"}\
            ]},\
            {name:"Armatura cactus", changes:[\
                {text:"Nuovo aspetto: l'armatura diventa verde e due cactus ti seguono, crescendo con i danni accumulati."}\
            ]}\
        ]},\
        {name:"QOL", lines:[\
            "Nome dell'abilità: quando usi un'abilità, il suo nome appare sopra di te, del colore della sua tipologia, e svanisce salendo.",\
            "Parole di stato: STORDITO, IMMOBILIZZATO e ASSORBITO appaiono sopra la testa di chi li subisce, senza sfondo.",\
            "Raggio delle abilità: il cerchio a terra ora è verde per la squadra di chi la usa e rosso per i nemici.",\
            "Riepilogo alla morte: in chat leggi chi ti ha ucciso, con cosa e quanti danni hai subito nel round. Premi [Analisi] per vedere tutte le fonti.",\
            "Registro partite: in ogni round della timeline, il pulsante \"Danni e cure\" mostra i danni subiti e le cure ricevute da tutti i giocatori, con le fonti.",\
            "Stordimento: al posto delle particelle, 5 paperelle girano intorno alla testa. Nella hotbar ci sono uova di pollo al posto delle patate velenose.",\
            "Armatura cactus: sopra la barra degli oggetti un solo cactus, con i secondi rimasti e i danni accumulati. Prima l'orologio si confondeva con il Portale.",\
            "Danno Anello: nuovo suono quando colpisce.",\
            "Teletrasporto dell'End: tenendolo in mano vedi dove arriverai. Il cerchio è rosso se la strada è bloccata."\
        ]},\
        {name:"Bugfix", lines:[\
            "Teletrasporto dell'End: non si blocca più quando guardi verso il basso o sei sulle scale. Ora scivola lungo il pavimento e sale i gradini.",\
            "Pozioni: non vengono più annunciate se l'overtime le farebbe sparire prima del tempo.",\
            "Respiro congelante: ora colpisce anche i nemici molto vicini.",\
            "Overtime: l'anello a volte diventava un corridoio sottile, ora si chiude in modo uniforme da tutti i lati.",\
            "I numeri di danno, cura e barriera non si spargevano più: ora si spostano di poco, entro 1 blocco."\
        ]}\
    ]},\
{update:"big_beasts_1_0",\
    sections:[\
        {name:"Nuovi contenuti", lines:[\
            "Selezione delle abilità: nuovo menu con icone, descrizioni e statistiche.",\
            "Le abilità si possono scegliere a caso, per un solo tipo o per tutti.",\
            "NPC nella stanza di spawn: riapre il menu delle abilità fino a 5 secondi prima dell'apertura dei cancelli.",\
            "Nuova mappa: Oshanbridges.",\
            {title:"Abilità offensive"},\
            {name:"Tornado", type:"new", text:"un tornado che avanza lentamente, danneggia i nemici e respinge i proiettili."},\
            {name:"Sputo di seppia", type:"new", text:"si carica tenendo premuto e spruzza inchiostro al rilascio. Con abbastanza colpi a segno infligge danni puri."},\
            {title:"Abilità di controllo"},\
            {name:"Orda di mucche", type:"new", text:"mucche che avanzano e stordiscono i nemici al contatto."},\
            {name:"Pugno dello slime", type:"new", text:"il prossimo colpo di spada scaraventa via il nemico, che viene stordito se sbatte contro un muro."},\
            {title:"Abilità di supporto"},\
            {name:"Portale", type:"new", text:"un portale in cui tornare per curarsi."},\
            {title:"Abilità supreme"},\
            {name:"Ragno madre", type:"new", text:"un ragno che salta verso il bersaglio e lo avvelena. Alla morte si separa in tre ragnetti."},\
            {name:"Uovo di fenice", type:"new", text:"un uovo che fa rinascere chi muore mentre è in campo."},\
            {name:"Armatura cactus", type:"new", text:"spine che assorbono parte dei danni e si possono far esplodere."},\
            {title:"Pozioni"},\
            {name:"Pozione del Ghiaccio", type:"new", text:"i colpi di spada rallentano e indeboliscono chi viene colpito."},\
            {title:"2v2"},\
            {name:"Modalità 2v2", type:"new", text:"due contro due, in coda rapida o in una stanza custom. Vince il round l'ultima squadra in piedi."},\
            {name:"Vite di squadra", type:"new", text:"ogni round perso toglie una vita a tutta la squadra."},\
            {name:"Niente fuoco amico", type:"new", text:"spada e abilità non colpiscono gli alleati."},\
            "Se un giocatore esce la partita continua. Se una squadra resta vuota, vince l'altra.",\
            {title:"Festeggiamenti"},\
            {name:"Presentazione della partita", type:"new", text:"le squadre vengono presentate su un palco prima dell'inizio."},\
            {name:"Fine round", type:"new", text:"fuochi d'artificio per chi vince il round."},\
            {name:"Stand della vittoria", type:"new", text:"a fine partita le statue dei vincitori compaiono sul palco."},\
            "Anche gli spettatori assistono dal palco."\
        ]},\
        {name:"Bilanciamento", lines:[\
            {title:"Generale"},\
            "Colpi di spada: 20 → 10 danni.",\
            "Combo: ogni 3 colpi di fila ottieni +2 XP e infliggi +10 danni.",\
            "Resistenza al knockback: 50% → 0%.",\
            {name:"Anti-camp", type:"new", text:"chi non combatte per 10 secondi diventa visibile a tutti, anche attraverso i muri."},\
            {title:"Overtime"},\
            {name:"Anello", type:"new", text:"parte dai bordi della mappa e si stringe di 1 blocco ogni 2 secondi verso un punto casuale, fino a 3x3."},\
            {name:"Danno Anello (prima Veleno)", changes:[\
                {type:"rework", text:"colpisce solo chi è fuori dall'anello"},\
                {type:"rework", text:"20 HP al secondo → 2% della vita attuale ogni mezzo secondo (minimo 5 HP)"}\
            ]},\
            "Inizio: 100 → 120 secondi.",\
            "Aumento dei danni: 50% → 33%.",\
            {title:"Mappe"},\
            {name:"Antithetical", type:"removed", text:"sostituita da Oshanbridges."},\
            {title:"Pozioni (prima Power-up)"},\
            {name:"Pozione del Ringiovanimento (prima Cura)", changes:[\
                {type:"nerf", text:"cura rigenerativa 250 → 200 HP"},\
                {type:"new", text:"dà anche una barriera da 100 HP per 7 secondi"}\
            ]},\
            {name:"Pozione della Furia (prima Berserk)", changes:[\
                {type:"nerf", text:"durata 10 → 7 secondi"}\
            ]},\
            "Le pozioni non compaiono più durante l'overtime.",\
            {title:"Effetti"},\
            {name:"Barriera", type:"new", text:"assorbe i danni al posto della vita. Non ferma i danni puri e il Danno Anello."},\
            {name:"Rigenerazione", type:"buff", text:"cura più velocemente, ogni 0,25 → 0,2 secondi."},\
            {name:"Immobilizzazione", type:"buff", text:"ora impedisce l'uso di abilità basate sul movimento."},\
            {name:"Veleno", type:"new", text:"infligge 7 danni al secondo finché dura."},\
            {name:"Debolezza", type:"new", text:"riduce di una percentuale i danni inflitti. Più fonti si sommano."},\
            {title:"Abilità"},\
            {name:"Spara Biscotto", note:"Lo Spara Biscotto era forte, e aveva bisogno di un piccolo ritocco.", changes:[\
                {type:"nerf", text:"danni per biscotto 12 → 11"}\
            ]},\
            {name:"Respiro congelante", note:"Il danno era molto affidabile, ora con un nerf al danno ma con un debuff nuovo dovrebbe creare situazioni interessanti.", changes:[\
                {type:"nerf", text:"danni 125 → 110"},\
                {type:"buff", text:"rallentamento 35% → 40%"},\
                {type:"buff", text:"colpisce più facilmente da vicino"},\
                {type:"new", text:"riduce anche il salto del 40% per 3 secondi"}\
            ]},\
            {name:"Spada di fiamme → Zanne cremisi", note:"L'effetto delle combo della Spada di fiamme era interessante, ma oltre ad essere difficile da bilanciare era anche macchinoso da usare. Un'abilità basata sul danno extra della spada però serve: Zanne cremisi è più semplice e premia chi tiene da parte l'XP.", changes:[\
                {type:"rework", text:"Spada di fiamme sostituita da Zanne cremisi"},\
                {type:"new", text:"costa 25 XP per una carica, poi ne compra in automatico una ogni 25 XP che restano (massimo 4)"},\
                {type:"new", text:"ogni colpo di spada consuma una carica e infligge danni abilità crescenti: +20, +24, +28, +32. Conviene risparmiare XP, ma si può attivare anche prima"},\
                {type:"new", text:"+10% di velocità di movimento finché è attiva, a prescindere dalle cariche"},\
                {type:"new", text:"le cariche durano 3 secondi; riattivandola si ricalcolano e la durata riparte"},\
                {type:"nerf", text:"portata extra +3 → +1 blocco"},\
                {type:"buff", text:"l'XP si rigenera anche mentre è attiva"}\
            ]},\
            {name:"Distributore rigenerativo", note:"L'abilità era ok, ma stiamo testando come potrebbe essere questo nuovo tipo di salute.", changes:[\
                {type:"rework", text:"la salute ora si conta in colpi, 140 HP → 7 colpi"}\
            ]},\
            {name:"Scudo osseo", note:"L'abilità non dava un vero senso di protezione, e ora dovresti essere al sicuro da danni abilità per un bel po', ma bisogna attivarla al momento giusto o rimani senza difese né cure per molto.", changes:[\
                {type:"buff", text:"teschi 5 → 6"},\
                {type:"buff", text:"durata 7 → 10 secondi"},\
                {type:"nerf", text:"cura per teschio 30 → 25 HP"},\
                {type:"nerf", text:"ricarica 17 → 30 secondi"},\
                {type:"removed", text:"riduzione del 50% dei danni di spada"}\
            ]},\
            {name:"Teletrasporto dell'End", note:"Abilità molto semplice ma popolare, un piccolo nerf per compensare ai ritmi frenetici che crea.", changes:[\
                {type:"nerf", text:"ricarica 15 → 18 secondi"}\
            ]},\
            {name:"Impulso magnetico", note:"Abilità molto affidabile, ma il range era troppo piccolo. Inoltre il piccolo ritocco all'attivazione dovrebbe migliorare il feeling all'uso.", changes:[\
                {type:"buff", text:"raggio 6 → 7 blocchi"},\
                {type:"rework", text:"non si attiva se non ci sono nemici vicini"}\
            ]},\
            {name:"Colpo folgorante", note:"L'abilità tendeva ad essere awkward, era studiata per le lunghe distanze ma paradossalmente era meglio usarla da vicino.", changes:[\
                {type:"removed", text:"Abilità rimossa."}\
            ]},\
            {name:"Scambio", note:"L'abilità è estremamente situazionale, ma potrebbe fare ritorno nelle 2v2.", changes:[\
                {type:"removed", text:"Abilità rimossa."}\
            ]}\
        ]},\
        {name:"QOL", lines:[\
            "Tempo per scegliere le abilità: 25 → 55 secondi.",\
            "Pausa tra un round e l'altro: 3 → 5 secondi.",\
            "Danno Anello: nuovo suono quando colpisce, e lo sentono anche i giocatori vicini.",\
            "I power-up ora si chiamano Pozioni, con un nuovo aspetto e un suono quando vengono bevute.",\
            "Pozioni: l'annuncio dice quale sta arrivando. La zona di comparsa è illuminata, con cerchi del colore della pozione e un conto alla rovescia sonoro negli ultimi 3 secondi.",\
            "Nuovi suoni dei colpi: spada e abilità ora si distinguono, e la combo ha un suono tutto suo.",\
            "A fine round e a fine partita viene annunciato il nome del vincitore sopra la barra degli oggetti.",\
            "Le abilità di Utilità ora si chiamano abilità di Controllo.",\
            "I nomi sopra la testa hanno il colore della propria squadra: ciano o rosso.",\
            "Gli effetti si riconoscono dal colore delle particelle: ognuno ha il suo.",\
            "Abilità che agganciano un nemico: una linea mostra la mira. Se puoi agganciarlo diventa verde, con un cerchio ai suoi piedi e un suono.",\
            "Statistiche della partita: aggiunti i danni assorbiti dalla barriera.",\
            "Manuale: nuova sezione Meccaniche, con le regole su round, XP, combo, ricariche, overtime e anti-camp.",\
            {title:"Actionbar"},\
            {name:"Effetti attivi", type:"new", text:"in fondo all'actionbar compaiono le icone degli effetti che hai addosso, con i secondi che mancano alla fine."},\
            {name:"Numeri sui vetri", type:"new", text:"durante la ricarica, la quantità del vetro al posto dell'abilità è il numero di secondi che mancano."},\
            {name:"Impostazioni", type:"new", text:"nella sezione Actionbar puoi scegliere dove vedere le ricariche (actionbar lunghe, actionbar corte o numeri sui vetri) e se mostrare gli effetti."},\
            {name:"Cariche", type:"new", text:"tra gli effetti attivi compaiono anche le cariche delle abilità, con la loro icona."}\
        ]},\
        {name:"Bugfix", lines:[\
            "Risolto: l'overtime a volte restava attivo nel round successivo.",\
            "Risolto: gli oggetti di gioco venivano dati anche a chi non stava giocando.",\
            "Risolto: a inizio round le ricariche delle abilità potevano andare in negativo.",\
            "Risolto: la prima abilità offensiva della partita poteva essere gratis.",\
            "Risolto: a fine partita restava la barra dell'XP.",\
            "Risolto: spada e abilità si potevano buttare o spostare nell'inventario.",\
            "Risolto: usare le abilità dalla mano sinistra faceva sparire altri oggetti.",\
            "Risolto: in certi casi, morendo in partita si rinasceva in lobby.",\
            "Risolto: durante la presentazione gli avversari potevano colpirsi e togliersi vita."\
        ]},\
        {name:"Performance", lines:[]}\
    ]}\
]
