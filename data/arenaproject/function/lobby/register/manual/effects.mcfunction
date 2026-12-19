##########################################################
## Chiamata da arenaproject:lobby/register/manual       ##
## Effetti del manuale: solo cosa fanno, senza dire chi ##
## li provoca (andrebbe aggiornato a ogni cambio). I    ##
## numeri della Rigenerazione vengono da                ##
## arenaproject:data/modes/1v1 (regen*), quelli del     ##
## Veleno da poisonDamage                               ##
##########################################################

data modify storage nevlobby:games list[-1].manual.sections[1].entries append value {name:"Rigenerazione",color:"green",kind:"Effetto positivo",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:gui",sprite:"mob_effect/regeneration"},\
        summary:"Recuperi vita un po' alla volta",\
        description:[\
            "Ottieni una riserva di punti salute, che ti cura a piccoli impulsi",\
            "Più cure rigenerative si sommano nella stessa riserva",\
            "Ogni colpo che subisci ti toglie una parte della riserva",\
            "A vita piena la riserva si consuma lo stesso"\
        ],\
        stats:[\
            {label:"Cura",value:"50 punti salute al secondo"},\
            {label:"Riserva persa per colpo",value:"10 punti salute"}\
        ]}

data modify storage nevlobby:games list[-1].manual.sections[1].entries append value {name:"Barriera",color:"green",kind:"Effetto positivo",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:gui",sprite:"mob_effect/absorption"},\
        summary:"Subisce i danni al posto tuo",\
        description:[\
            "Finché dura, i colpi tolgono punti salute alla barriera e non a te",\
            "Il danno in eccesso si perde: anche l'ultimo colpo che la rompe non ti ferisce",\
            "I colpi assorbiti non riducono la Rigenerazione",\
            "Non si somma: una nuova barriera sostituisce quella che hai, se non è più piccola",\
            "Non protegge dai danni puri e dal Danno Anello"\
        ]}

data modify storage nevlobby:games list[-1].manual.sections[1].entries append value {name:"Velocità",color:"green",kind:"Effetto positivo",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:gui",sprite:"mob_effect/speed"},\
        summary:"Ti muovi più in fretta",\
        description:[\
            "Aumenta la tua velocità di movimento"\
        ]}

data modify storage nevlobby:games list[-1].manual.sections[1].entries append value {name:"Rallentamento",color:"red",kind:"Effetto negativo",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:gui",sprite:"mob_effect/slowness"},\
        summary:"Ti muovi e salti di meno",\
        description:[\
            "Riduce la velocità di movimento e l'altezza del salto"\
        ]}

data modify storage nevlobby:games list[-1].manual.sections[1].entries append value {name:"Immobilizzazione",color:"red",kind:"Effetto negativo",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:gui",sprite:"mob_effect/weaving"},\
        summary:"Non puoi muoverti né saltare",\
        description:[\
            "Blocca il movimento e il salto",\
            "Non puoi usare le abilità di movimento, come il Teletrasporto dell'End",\
            "Puoi comunque attaccare e usare le altre abilità"\
        ]}

data modify storage nevlobby:games list[-1].manual.sections[1].entries append value {name:"Silenziamento",color:"red",kind:"Effetto negativo",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:gui",sprite:"statistics/item_broken"},\
        summary:"Non puoi usare le abilità",\
        description:[\
            "Impedisce l'uso di tutte le abilità",\
            "Puoi comunque muoverti e usare la spada"\
        ]}

data modify storage nevlobby:games list[-1].manual.sections[1].entries append value {name:"Stordimento",color:"red",kind:"Effetto negativo",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:particles",sprite:"angry"},\
        summary:"Non puoi fare niente",\
        description:[\
            "Non puoi muoverti né saltare",\
            "Non puoi attaccare né usare le abilità",\
            "Le abilità che avevi già attivato continuano"\
        ]}

data modify storage nevlobby:games list[-1].manual.sections[1].entries append value {name:"Veleno",color:"red",kind:"Effetto negativo",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:gui",sprite:"mob_effect/poison"},\
        summary:"Perdi vita un po' alla volta",\
        description:[\
            "Ogni secondo subisci danno, finché dura",\
            "La durata si aggiorna se una nuova fonte di Veleno ha una durata maggiore di quella attuale"\
        ],\
        stats:[\
            {label:"Danno",value:"7 punti salute al secondo"}\
        ]}

data modify storage nevlobby:games list[-1].manual.sections[1].entries append value {name:"Debolezza",color:"red",kind:"Effetto negativo",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:gui",sprite:"mob_effect/weakness"},\
        summary:"Infliggi meno danni",\
        description:[\
            "Riduce di una percentuale i danni che infliggi, con la spada e con le abilità",\
            "Più fonti di Debolezza si sommano, ognuna con la sua durata",\
            "Non riduce i danni puri"\
        ],\
        stats:[\
            {label:"Riduzione massima",value:"99%"}\
        ]}
