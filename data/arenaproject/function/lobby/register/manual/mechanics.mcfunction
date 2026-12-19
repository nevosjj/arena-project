##########################################################
## Chiamata da arenaproject:lobby/register/manual       ##
## Meccaniche del manuale: le regole della partita. I   ##
## numeri sono copiati a mano da                        ##
## arenaproject:data/powerups/1v1 (tempi dei power-up), ##
## arenaproject:data/modes/1v1 (XP, combo, overtime,    ##
## vita, campTime), match/round/end_selection (prime    ##
## ricariche) e tick/match_stopwatches (selezione): se  ##
## cambiano lì, vanno cambiati anche qui                ##
##########################################################

data modify storage nevlobby:games list[-1].manual.sections[2].entries append value {name:"Round e vittoria",color:"gold",kind:"Meccanica",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/totem_of_undying"},\
        item:"totem_of_undying",\
        summary:"Vinci 2 round per vincere la partita",\
        description:[\
            "Il round lo vince l'ultima squadra in piedi",\
            "Chi perde il round perde una vita: chi le finisce perde la partita",\
            "A ogni nuovo round si riparte a vita piena, con 0 XP e le ricariche da capo",\
            "Se dopo l'apertura dei cancelli una squadra resta senza giocatori, l'altra vince la partita"\
        ],\
        stats:[\
            {label:"Punti salute",value:"2000"},\
            {label:"Vite",value:"2"}\
        ]}

data modify storage nevlobby:games list[-1].manual.sections[2].entries append value {name:"Scelta delle abilità",color:"light_purple",kind:"Meccanica",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/ender_eye"},\
        item:"ender_eye",\
        summary:"A inizio partita scegli un'abilità per ogni tipo",\
        description:[\
            "Scegli un'abilità offensiva, una di controllo, una di supporto e una suprema",\
            "Puoi anche farle scegliere a caso, una alla volta o tutte insieme",\
            "Per cambiarle clicca l'NPC nella stanza di spawn, fino a 5 secondi prima che si aprano i cancelli",\
            "Le abilità scelte restano le stesse per tutta la partita"\
        ],\
        stats:[\
            {label:"Tempo per scegliere",value:"55 secondi"}\
        ]}

data modify storage nevlobby:games list[-1].manual.sections[2].entries append value {name:"XP",color:"green",kind:"Meccanica",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/experience_bottle"},\
        item:"experience_bottle",\
        summary:"Serve per usare le abilità offensive",\
        description:[\
            "La ottieni col passare del tempo",\
            "La ottieni con ogni colpo di spada all'avversario",\
            "Completare una combo ne dà un po' in più",\
            "Oltre il limite, l'XP che ottieni va sprecata"\
        ],\
        stats:[\
            {label:"Tempo",value:"+8 XP al secondo"},\
            {label:"Colpo di spada",value:"+4 XP"},\
            {label:"Combo",value:"+2 XP"},\
            {label:"Limite",value:"100 XP"}\
        ]}

data modify storage nevlobby:games list[-1].manual.sections[2].entries append value {name:"Combo",color:"aqua",kind:"Meccanica",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/iron_sword"},\
        item:"iron_sword",\
        summary:"Colpi di spada di fila danno XP e danni extra",\
        description:[\
            "Ogni 3 colpi di spada di fila completi una combo",\
            "Il colpo che la completa infligge danni extra e dà XP extra",\
            "Se subisci un colpo di spada, il conto riparte da zero"\
        ],\
        stats:[\
            {label:"Danno di un colpo",value:"10"},\
            {label:"Danni extra",value:"+10"},\
            {label:"XP extra",value:"+2 XP"}\
        ]}

data modify storage nevlobby:games list[-1].manual.sections[2].entries append value {name:"Ricariche",color:"yellow",kind:"Meccanica",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/clock_00"},\
        item:"clock",\
        summary:"Quando puoi usare di nuovo un'abilità",\
        description:[\
            "Le abilità di controllo e di supporto non costano XP: dopo l'uso vanno in ricarica",\
            "Le abilità offensive non hanno ricarica: costano XP",\
            "A inizio round controllo e supporto sono pronte dopo pochi secondi",\
            "La suprema si carica una volta sola, dall'inizio del round",\
            "Puoi usare la suprema una volta per round"\
        ],\
        stats:[\
            {label:"Controllo e supporto a inizio round",value:"5 secondi"}\
        ]}

# Le schede dei singoli power-up le aggiunge arenaproject:lobby/register/manual/powerups
data modify storage nevlobby:games list[-1].manual.sections[2].entries append value {name:"Power-up",color:"light_purple",kind:"Meccanica",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:blocks",sprite:"block/dragon_egg"},\
        item:"dragon_egg",\
        summary:"Potenziamenti che compaiono sulla mappa durante il round",\
        description:[\
            "Ne compare uno alla volta, di tipo e in un punto casuali",\
            "Poco prima vengono annunciati il tipo e il punto",\
            "Lo prende chi ci passa sopra per primo, con effetto immediato",\
            "Se nessuno lo prende, sparisce",\
            "In overtime non ne compaiono altri"\
        ],\
        stats:[\
            {label:"Primo power-up",value:"40 secondi dopo l'apertura dei cancelli"},\
            {label:"Successivi",value:"40 secondi dopo che il precedente è stato preso o è sparito"},\
            {label:"Annuncio",value:"10 secondi prima"},\
            {label:"Permanenza",value:"5 secondi"}\
        ],\
        entries:[]}

data modify storage nevlobby:games list[-1].manual.sections[2].entries append value {name:"Overtime",color:"red",kind:"Meccanica",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:gui",sprite:"mob_effect/wither"},\
        summary:"Se il round dura troppo, i danni aumentano e un anello si stringe",\
        description:[\
            "Comincia un po' di tempo dopo l'apertura dei cancelli e dura fino a fine round",\
            "Aumenta tutti i danni di colpi e abilità",\
            "Un anello rosso parte dai bordi della mappa e si stringe fino a lasciare poco spazio",\
            "Chi è fuori dall'anello subisce il Danno Anello ogni mezzo secondo, anche con una Barriera",\
            "Il Danno Anello non è letale",\
            "Non compaiono altri power-up"\
        ],\
        stats:[\
            {label:"Inizio",value:"dopo 120 secondi"},\
            {label:"Danni",value:"+33%"},\
            {label:"Danno Anello",value:"2% della vita attuale ogni mezzo secondo, minimo 5 punti salute"},\
            {label:"Velocità dell'anello",value:"1 blocco ogni 2 secondi per lato"},\
            {label:"Dimensione finale",value:"3x3 blocchi"}\
        ]}

data modify storage nevlobby:games list[-1].manual.sections[2].entries append value {name:"Anti-camp",color:"white",kind:"Meccanica",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:gui",sprite:"friends/presence_all"},\
        summary:"Se non combatti, tutti vedono dove sei",\
        description:[\
            "Se per un po' non dai e non ricevi colpi, il tuo contorno si illumina",\
            "Si vede anche attraverso i muri",\
            "Finisce appena colpisci o vieni colpito, con la spada o con un'abilità",\
            "Vale anche colpire un'evocazione nemica",\
            "Il Danno Anello non conta come colpo"\
        ],\
        stats:[\
            {label:"Tempo senza combattere",value:"10 secondi"}\
        ]}

data modify storage nevlobby:games list[-1].manual.sections[2].entries append value {name:"2v2",color:"dark_aqua",kind:"Meccanica",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/name_tag"},\
        item:"name_tag",\
        summary:"Due contro due, con le vite in comune",\
        description:[\
            "Le vite sono della squadra: ogni round perso ne toglie una a tutti e due",\
            "Se muori, guardi da spettatore fino al round successivo",\
            "Non puoi colpire il tuo alleato, né con la spada né con le abilità",\
            "Se un giocatore esce, la partita continua"\
        ]}

# Colori: quelli dei numeri di danno (arenaproject:health/texts/damage). Il Danno Anello non ha un numero:
# è il rosso delle pareti (arenaproject:match/overtime/ring/summon)
data modify storage nevlobby:games list[-1].manual.sections[2].entries append value {name:"Tipologie danni",color:"red",kind:"Meccanica",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:gui",sprite:"mob_effect/instant_damage"},\
        summary:"Quali danni esistono e da dove vengono",\
        terms:[\
            {name:"Danni di spada",color:"#FFC78F",text:"vengono dai colpi di spada e dalle combo"},\
            {name:"Danni abilità",color:"#F9A3FF",text:"vengono dalle abilità, evocazioni ed effetti applicati con le abilità"},\
            {name:"Danni puri",color:"#FFFFFF",text:"ignorano certi effetti (Barriera, Debolezza) e difese nemiche"},\
            {name:"Danno Anello",color:"#D91E1E",text:"colpisce chi è fuori dall'anello, ignorando le difese e la Barriera"}\
        ]}

data modify storage nevlobby:games list[-1].manual.sections[2].entries append value {name:"Evocazioni",color:"dark_green",kind:"Meccanica",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/armor_stand"},\
        item:"armor_stand",\
        summary:"Creature e oggetti creati dalle abilità",\
        description:[\
            "I nemici possono distruggerle con la spada e con le abilità",\
            "Esistono due tipi di salute: a colpi e a punti salute",\
            "A colpi: ogni colpo ne toglie uno, qualunque sia il danno",\
            "A punti salute: si riduce in base al danno subìto",\
            "Per ora tutte le evocazioni hanno la salute a colpi",\
            "Colpirle non dà XP e non conta per le combo"\
        ]}
