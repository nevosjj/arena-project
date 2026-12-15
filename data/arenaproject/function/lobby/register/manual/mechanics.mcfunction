##########################################################
## Chiamata da arenaproject:lobby/register/manual       ##
## Meccaniche del manuale: le regole della partita. I   ##
## numeri sono copiati a mano da                        ##
## arenaproject:data/modes/1v1 (XP, combo, overtime,    ##
## vita, campTime), match/round/end_selection (prime    ##
## ricariche) e tick/match_stopwatches (selezione): se  ##
## cambiano lì, vanno cambiati anche qui                ##
##########################################################

data modify storage nevlobby:games list[-1].manual.sections[3].entries append value {name:"Round e vittoria",color:"gold",kind:"Meccanica",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/totem_of_undying"},\
        item:"totem_of_undying",\
        summary:"Vinci 2 round per vincere la partita",\
        description:[\
            "Il round finisce quando un giocatore resta senza punti salute",\
            "Chi muore perde una vita: chi le finisce perde la partita",\
            "A ogni nuovo round si riparte a vita piena, con 0 XP e le ricariche da capo",\
            "Chi esce dopo l'apertura dei cancelli perde la partita"\
        ],\
        stats:[\
            {label:"Punti salute",value:"2000"},\
            {label:"Vite",value:"2"}\
        ]}

data modify storage nevlobby:games list[-1].manual.sections[3].entries append value {name:"Scelta delle abilità",color:"light_purple",kind:"Meccanica",\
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

data modify storage nevlobby:games list[-1].manual.sections[3].entries append value {name:"XP",color:"green",kind:"Meccanica",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/experience_bottle"},\
        item:"experience_bottle",\
        summary:"L'energia che spendi per le abilità offensive",\
        description:[\
            "La ottieni col passare del tempo",\
            "La ottieni con ogni colpo corpo a corpo all'avversario",\
            "Completare una combo ne dà un po' in più",\
            "Oltre il limite, l'XP che ottieni va sprecata"\
        ],\
        stats:[\
            {label:"Tempo",value:"+8 XP al secondo"},\
            {label:"Colpo corpo a corpo",value:"+4 XP"},\
            {label:"Combo",value:"+2 XP"},\
            {label:"Limite",value:"100 XP"}\
        ]}

data modify storage nevlobby:games list[-1].manual.sections[3].entries append value {name:"Combo",color:"aqua",kind:"Meccanica",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/iron_sword"},\
        item:"iron_sword",\
        summary:"Colpi corpo a corpo di fila danno XP e danni extra",\
        description:[\
            "Ogni 3 colpi corpo a corpo di fila completi una combo",\
            "Il colpo che la completa infligge danni extra e dà XP extra",\
            "Se subisci un colpo corpo a corpo, il conto riparte da zero"\
        ],\
        stats:[\
            {label:"Danno di un colpo",value:"10"},\
            {label:"Danni extra",value:"+10"},\
            {label:"XP extra",value:"+2 XP"}\
        ]}

data modify storage nevlobby:games list[-1].manual.sections[3].entries append value {name:"Ricariche",color:"yellow",kind:"Meccanica",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/clock_00"},\
        item:"clock",\
        summary:"Quando puoi usare di nuovo un'abilità",\
        description:[\
            "Le abilità di controllo, di supporto e supreme non costano XP: dopo l'uso vanno in ricarica",\
            "Le abilità offensive non hanno ricarica: costano XP",\
            "A inizio round controllo e supporto sono pronte dopo pochi secondi",\
            "La suprema parte invece con la ricarica intera"\
        ],\
        stats:[\
            {label:"Controllo e supporto a inizio round",value:"5 secondi"}\
        ]}

data modify storage nevlobby:games list[-1].manual.sections[3].entries append value {name:"Overtime",color:"red",kind:"Meccanica",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:gui",sprite:"mob_effect/wither"},\
        item:"wither_rose",\
        summary:"Se il round dura troppo, i danni aumentano e un anello si stringe",\
        description:[\
            "Comincia un po' di tempo dopo l'apertura dei cancelli e dura fino a fine round",\
            "Aumenta tutti i danni di colpi e abilità",\
            "Un anello rosso parte dai bordi della mappa e si stringe fino a lasciare poco spazio",\
            "Chi è fuori dall'anello perde punti salute ogni mezzo secondo per il veleno, anche con una Barriera",\
            "Il veleno non uccide: ti lascia almeno 1 punto salute",\
            "Non compaiono altri power-up"\
        ],\
        stats:[\
            {label:"Inizio",value:"dopo 120 secondi"},\
            {label:"Danni",value:"+33%"},\
            {label:"Veleno",value:"2% della vita attuale ogni mezzo secondo, minimo 5 punti salute"},\
            {label:"Velocità dell'anello",value:"1 blocco ogni 2 secondi per lato"},\
            {label:"Dimensione finale",value:"3x3 blocchi"}\
        ]}

data modify storage nevlobby:games list[-1].manual.sections[3].entries append value {name:"Anti-camp",color:"white",kind:"Meccanica",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:gui",sprite:"mob_effect/glowing"},\
        item:"spectral_arrow",\
        summary:"Se non combatti, tutti vedono dove sei",\
        description:[\
            "Se per un po' non dai e non ricevi colpi, il tuo contorno si illumina",\
            "Si vede anche attraverso i muri",\
            "Finisce appena colpisci o vieni colpito, con la spada o con un'abilità",\
            "Vale anche colpire un'evocazione nemica",\
            "Il veleno dell'overtime non conta come colpo"\
        ],\
        stats:[\
            {label:"Tempo senza combattere",value:"10 secondi"}\
        ]}

