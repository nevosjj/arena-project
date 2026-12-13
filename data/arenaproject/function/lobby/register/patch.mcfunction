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
## Le sezioni senza righe non si vedono; senza nessuna  ##
## riga Arena non compare tra i giochi cambiati         ##
##########################################################

data modify storage nevlobby:games list[-1].patch set value {version:"",\
    sections:[\
        {name:"Nuovi contenuti", lines:[\
            "Selezione delle abilità: nuovo menu con icone, descrizioni e statistiche di ogni abilità.",\
            "Puoi scegliere un'abilità a caso, per un solo tipo o per tutti.",\
            "NPC nella stanza di spawn: cliccalo per riaprire il menu e cambiare abilità fino a 5 secondi prima che si aprano i cancelli."\
        ]},\
        {name:"Bilanciamento", lines:[\
            "Attacchi corpo a corpo: 20 → 10 danni.",\
            "Combo: ogni 3 colpi di fila ottieni +2 XP e infliggi +10 danni.",\
            "Resistenza al knockback: 50% → 0%.",\
            "Overtime, inizio: 100 → 120 secondi.",\
            "Overtime, veleno: 20 HP → 2% della vita attuale al secondo (minimo 5 HP).",\
            "Overtime, aumento dei danni: 50% → 33%.",\
            "Berserk ora si chiama Furia: durata 10 → 7 secondi.",\
            "I power-up non compaiono più durante l'overtime.",\
            "Rigenerazione: cura più velocemente, ogni 0,25 → 0,2 secondi.",\
            {name:"Spara Biscotto", changes:[\
                {type:"nerf", text:"danni per biscotto 12 → 11"}\
            ]},\
            {name:"Respiro congelante", changes:[\
                {type:"nerf", text:"danni 125 → 110"},\
                {type:"buff", text:"rallentamento 35% → 40%"},\
                {type:"buff", text:"colpisce più facilmente da vicino"},\
                {type:"new", text:"riduce anche il salto del 40% per 3 secondi"}\
            ]},\
            {name:"Distributore rigenerativo", changes:[\
                {type:"rework", text:"la salute ora si conta in colpi, 140 HP → 7 colpi"}\
            ]},\
            {name:"Scudo osseo", changes:[\
                {type:"buff", text:"teschi 5 → 6"},\
                {type:"buff", text:"durata 7 → 10 secondi"},\
                {type:"nerf", text:"cura per teschio 30 → 25 HP"},\
                {type:"nerf", text:"ricarica 17 → 30 secondi"},\
                {type:"removed", text:"riduzione del 50% dei danni corpo a corpo"}\
            ]},\
            {name:"Teletrasporto dell'End", changes:[\
                {type:"nerf", text:"ricarica 15 → 18 secondi"}\
            ]},\
            {name:"Impulso magnetico", changes:[\
                {type:"buff", text:"raggio 6 → 7 blocchi"},\
                {type:"rework", text:"non si attiva se non ci sono nemici vicini"}\
            ]}\
        ]},\
        {name:"QOL", lines:[\
            "Tempo per scegliere le abilità: 25 → 55 secondi.",\
            "Power-up: l'annuncio dice quale sta arrivando, con una melodia diversa per ogni tipo.",\
            "Power-up: la zona di comparsa è illuminata e più visibile, con un conto alla rovescia sonoro negli ultimi 3 secondi.",\
            "Nuovi suoni dei colpi: corpo a corpo e abilità ora si distinguono, e la combo ha un suono tutto suo.",\
            "A fine round e a fine partita viene annunciato il nome del vincitore sopra la barra degli oggetti.",\
            "Le abilità di Utilità ora si chiamano abilità di Controllo."\
        ]},\
        {name:"Bugfix", lines:[\
            "Risolto: l'overtime a volte restava attivo nel round successivo.",\
            "Risolto: gli oggetti di gioco venivano dati anche a chi non stava giocando.",\
            "Risolto: a inizio round le ricariche delle abilità potevano andare in negativo.",\
            "Risolto: la prima abilità offensiva della partita poteva essere gratis.",\
            "Risolto: a fine partita restava la barra dell'XP.",\
            "Risolto: spada e abilità si potevano buttare o spostare nell'inventario.",\
            "Risolto: usare le abilità dalla mano sinistra faceva sparire altri oggetti.",\
            "Risolto: in certi casi, morendo in partita si rinasceva in lobby."\
        ]},\
        {name:"Performance", lines:[]}\
    ]}
