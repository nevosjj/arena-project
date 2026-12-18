##########################################################
## Chiamata da arenaproject:lobby/register              ##
## Patch notes di Arena (NPC Informazioni della lobby), ##
## nell'ultima voce del registro (quella di Arena)      ##
## Si tiene solo l'ultima patch. version: testo libero  ##
## (vuota: non si mostra). lines: un testo per riga,    ##
## per esempio lines:["Prima riga","Seconda riga"].     ##
## Al posto di un testo, nome con i suoi cambiamenti:   ##
## {name:"…",changes:[{type:"nerf",text:"…"}]}          ##
## type: nerf | buff | rework | removed | new           ##
## note (facoltativa, accanto a name): commento sotto i ##
## cambiamenti, con "Note dello sviluppatore: " davanti ##
## Cambiamento su una riga sola: {name, type, text}     ##
## Titolo in oro tra le righe: {title:"…"}              ##
## Le sezioni senza righe non si vedono; senza nessuna  ##
## riga Arena non compare tra i giochi cambiati         ##
##########################################################

data modify storage nevlobby:games list[-1].patch set value {version:"",\
    sections:[\
        {name:"Nuovi contenuti", lines:[\
            "Selezione delle abilità: nuovo menu con icone, descrizioni e statistiche di ogni abilità.",\
            "Puoi scegliere un'abilità a caso, per un solo tipo o per tutti.",\
            "NPC nella stanza di spawn: cliccalo per riaprire il menu e cambiare abilità fino a 5 secondi prima che si aprano i cancelli.",\
            "Nuova mappa: Oshanbridges.",\
            {title:"Nuove abilità"},\
            {name:"Tornado", type:"new", text:"abilità offensiva. Evoca un tornado che avanza dove guardi, danneggia i nemici vicini e respinge i loro proiettili."},\
            {name:"Sputo di seppia", type:"new", text:"abilità offensiva. Tieni premuto per caricarla e rilascia per spruzzare inchiostro davanti a te. Se colpisci abbastanza volte, diventa arcobaleno e infligge danni puri."},\
            {name:"Portale", type:"new", text:"abilità di supporto. Genera un portale sulla tua posizione, visibile solo alla tua squadra. Riattivala per tornarci e curarti: più a lungo è rimasto aperto, più salute recuperi."},\
            {name:"Orda di mucche", type:"new", text:"abilità di controllo. Evoca un'orda di mucche che carica davanti a te: esplodono al contatto con i nemici, danneggiandoli e stordendoli."},\
            {name:"Pugno dello slime", type:"new", text:"abilità di controllo. Il tuo prossimo colpo di spada scaraventa via il nemico: se sbatte contro un muro o un altro nemico, subisce danni e viene stordito."},\
            {title:"Abilità supreme"},\
            {name:"Ragno madre", type:"new", text:"evoca un ragno che salta verso il bersaglio e lo avvelena. Quando muore si divide in ragni più piccoli."},\
            {name:"Uovo di fenice", type:"new", text:"evoca un uovo che ti fa rinascere se muori, indebolito e con poca vita. I nemici possono distruggerlo."},\
            {name:"Scudo cactus", type:"new", text:"ti ricopri di spine che assorbono parte dei danni e crescono a ogni colpo subito. Quando ti sboccia un fiore sulla testa, riattivala per spararle ai nemici vicini. I danni puri la ignorano."},\
            {title:"2v2"},\
            {name:"Modalità 2v2", type:"new", text:"si gioca due contro due, in coda rapida o in una stanza custom. Il round lo vince l'ultima squadra in piedi: se muori, guardi il tuo alleato da spettatore fino al round dopo."},\
            {name:"Vite di squadra", type:"new", text:"le vite sono della squadra: ogni round perso ne toglie una a tutti e due."},\
            {name:"Niente fuoco amico", type:"new", text:"non puoi colpire il tuo alleato, né con la spada né con le abilità."},\
            "Se un giocatore esce la partita continua; se una squadra resta senza nessuno, l'altra vince a tavolino.",\
            {title:"Festeggiamenti!"},\
            {name:"Presentazione della partita", type:"new", text:"si parte da un palco sospeso in cielo! Una fanfara annuncia gli sfidanti, poi i nomi delle due squadre compaiono giganti uno dopo l'altro, ciano contro rosso, con tanto di VS tra le due. Poi tre colpi di conto alla rovescia... e si combatte!"},\
            {name:"Fine round", type:"new", text:"chi vince il round si gode qualche secondo di fuochi d'artificio tutt'intorno."},\
            {name:"Stand della vittoria", type:"new", text:"la vittoria si festeggia in grande! Dopo l'annuncio tutti tornano sul palco, dove la statua del vincitore (in 2v2 una per giocatore), con la sua skin, gira su se stessa e tira pugni all'aria in mezzo a un'esplosione di fuochi d'artificio."},\
            "Anche gli spettatori salgono sul palco: presentazione e festeggiamenti si guardano insieme a chi gioca."\
        ]},\
        {name:"Bilanciamento", lines:[\
            {title:"Generale"},\
            "Attacchi corpo a corpo: 20 → 10 danni.",\
            "Combo: ogni 3 colpi di fila ottieni +2 XP e infliggi +10 danni.",\
            "Resistenza al knockback: 50% → 0%.",\
            {name:"Anti-camp", type:"new", text:"se non dai né ricevi colpi per 10 secondi, il tuo contorno diventa visibile a tutti, anche attraverso i muri. Torni nascosto appena combatti."},\
            {title:"Overtime"},\
            {name:"Anello", type:"new", text:"una zona rossa parte dai bordi della mappa e si stringe di 1 blocco ogni 2 secondi verso un punto scelto a caso, fino a 3x3."},\
            {name:"Veleno", changes:[\
                {type:"rework", text:"colpisce solo chi è fuori dall'anello"},\
                {type:"rework", text:"20 HP al secondo → 2% della vita attuale ogni mezzo secondo (minimo 5 HP)"}\
            ]},\
            "Inizio: 100 → 120 secondi.",\
            "Aumento dei danni: 50% → 33%.",\
            {title:"Mappe"},\
            {name:"Antithetical", type:"removed", text:"mappa rimossa, al suo posto arriva Oshanbridges."},\
            {title:"Power-up"},\
            {name:"Ringiovanimento (prima Cura)", changes:[\
                {type:"nerf", text:"cura rigenerativa 250 → 200 HP"},\
                {type:"new", text:"dà anche una barriera da 100 HP per 7 secondi"}\
            ]},\
            {name:"Furia (prima Berserk)", changes:[\
                {type:"nerf", text:"durata 10 → 7 secondi"}\
            ]},\
            "I power-up non compaiono più durante l'overtime.",\
            {title:"Effetti"},\
            {name:"Barriera", type:"new", text:"assorbe i colpi al posto della tua vita. Il danno in eccesso dell'ultimo colpo si perde, ma non ferma il veleno dell'overtime."},\
            {name:"Rigenerazione", type:"buff", text:"cura più velocemente, ogni 0,25 → 0,2 secondi."},\
            {name:"Immobilizzazione", type:"buff", text:"ora impedisce l'uso di abilità basate sul movimento."},\
            {name:"Veleno", type:"new", text:"nuovo effetto: finché dura perdi 7 punti salute al secondo. La barriera lo assorbe e la Mela d'oro lo toglie. Se vieni avvelenato di nuovo, resta il veleno che dura di più."},\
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
            {name:"Spada di fiamme → Zanne cremisi", note:"L'effetto delle combo della Spada di fiamme era interessante, ma oltre ad essere difficile da bilanciare era anche macchinoso da usare. Un'abilità basata sul danno corpo a corpo extra però serve: Zanne cremisi è più semplice e premia chi tiene da parte l'energia.", changes:[\
                {type:"rework", text:"Spada di fiamme sostituita da Zanne cremisi"},\
                {type:"new", text:"costa 25 energia per una carica, poi ne compra in automatico una ogni 25 energia rimasta (massimo 4)"},\
                {type:"new", text:"ogni colpo di spada consuma una carica e infligge danni abilità crescenti: +20, +24, +28, +32. Conviene risparmiare energia, ma puoi attivarla anche prima"},\
                {type:"new", text:"+10% di velocità di movimento finché è attiva, a prescindere dalle cariche"},\
                {type:"new", text:"le cariche durano 3 secondi; riattivandola si ricalcolano e la durata riparte"},\
                {type:"nerf", text:"portata extra +3 → +1 blocco"},\
                {type:"buff", text:"l'energia si rigenera anche mentre è attiva"}\
            ]},\
            {name:"Distributore rigenerativo", note:"L'abilità era ok, ma stiamo testando come potrebbe essere questo nuovo tipo di salute.", changes:[\
                {type:"rework", text:"la salute ora si conta in colpi, 140 HP → 7 colpi"}\
            ]},\
            {name:"Scudo osseo", note:"L'abilità non dava un vero senso di protezione, e ora dovresti essere al sicuro da danni abilità per un bel po', ma bisogna attivarla al momento giusto o rimani senza difese né cure per molto.", changes:[\
                {type:"buff", text:"teschi 5 → 6"},\
                {type:"buff", text:"durata 7 → 10 secondi"},\
                {type:"nerf", text:"cura per teschio 30 → 25 HP"},\
                {type:"nerf", text:"ricarica 17 → 30 secondi"},\
                {type:"removed", text:"riduzione del 50% dei danni corpo a corpo"}\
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
            "Veleno dell'overtime: nuovo suono quando colpisce, e lo sentono anche i giocatori vicini.",\
            "Power-up: l'annuncio dice quale sta arrivando, con una melodia diversa per ogni tipo.",\
            "Power-up: la zona di comparsa è illuminata e più visibile, con un conto alla rovescia sonoro negli ultimi 3 secondi.",\
            "Nuovi suoni dei colpi: corpo a corpo e abilità ora si distinguono, e la combo ha un suono tutto suo.",\
            "A fine round e a fine partita viene annunciato il nome del vincitore sopra la barra degli oggetti.",\
            "Le abilità di Utilità ora si chiamano abilità di Controllo.",\
            "I nomi sopra la testa hanno il colore della propria squadra: ciano o rosso.",\
            "Barriera e Rigenerazione si riconoscono dalle particelle: gialle per la prima, rosa per la seconda.",\
            "Statistiche della partita: aggiunti i danni assorbiti dalla barriera.",\
            "Manuale: nuova sezione Meccaniche, con le regole su round, XP, combo, ricariche, overtime e anti-camp.",\
            {title:"Actionbar"},\
            {name:"Effetti attivi", type:"new", text:"in fondo all'actionbar compaiono le icone degli effetti che hai addosso, con i secondi che mancano alla fine."},\
            {name:"Numeri sui vetri", type:"new", text:"durante la ricarica, la quantità del vetro al posto dell'abilità è il numero di secondi che mancano."},\
            {name:"Impostazioni", type:"new", text:"nella sezione Actionbar puoi scegliere dove vedere le ricariche (actionbar lunghe, actionbar corte o numeri sui vetri) e se mostrare effetti e barriera."},\
            {name:"Cariche", type:"new", text:"tra gli effetti attivi compaiono anche le cariche rimaste di Zanne cremisi."}\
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
    ]}
