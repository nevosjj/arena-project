#############################################################
## Chiamata da arenaproject:lobby/register/manual          ##
## Supreme del manuale: solo quelle pronte (Ragno madre    ##
## e Uovo di fenice), con i testi copiati a mano da        ##
## arenaproject:data/abilities/ultimate. Quando ci saranno ##
## tutte, questa funzione si toglie e manual chiama type   ##
## anche per loro                                          ##
#############################################################

data modify storage nevlobby:games list[-1].manual.sections[0].entries append value {name:"Ragno madre",color:"gold",kind:"Abilità suprema",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/spider_spawn_egg"},\
        item:"spider_spawn_egg",\
        summary:"Evoca un ragno che salta verso il bersaglio e si divide alla morte",\
        description:[\
            "Bersagli un nemico visibile davanti a te",\
            "Ai tuoi piedi nasce un ragno madre, che resta fino alla fine del round",\
            "Salta subito e poi periodicamente verso il bersaglio, ovunque sia",\
            "In volo è un proiettile: il primo nemico che tocca subisce danno e Veleno",\
            "Può essere ucciso con abilità e colpi corpo a corpo",\
            "Quando muore si divide in tre ragni più piccoli e più rapidi, senza veleno"\
        ],\
        stats:[\
            {label:"Ricarica",value:"75 secondi"},\
            {label:"Gittata d'aggancio",value:"10 blocchi"},\
            {label:"Danno",value:"18 per salto"},\
            {label:"Veleno",value:"3 secondi"},\
            {label:"Intervallo di salto",value:"1 secondo"},\
            {label:"Salute",value:"9 colpi"},\
            {label:"Ragni figli",value:"3, con 6 di danno e 3 colpi di salute, un salto ogni mezzo secondo"}\
        ]}

data modify storage nevlobby:games list[-1].manual.sections[0].entries append value {name:"Uovo di fenice",color:"gold",kind:"Abilità suprema",\
        icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/gunpowder"},\
        item:"gunpowder",\
        summary:"Se muori mentre l'uovo esiste, rinasci nella sua posizione",\
        description:[\
            "All'altezza della tua testa nasce un uovo di fenice personale, che resta fermo lì per una durata",\
            "Se muori mentre l'uovo esiste, dopo un breve ritardo rinasci nella sua posizione con poca vita",\
            "Alla rinascita si azzera tutto: XP, effetti, barriera, rigenerazione e abilità attive. Restano solo le ricariche",\
            "Dopo la rinascita infliggi molti meno danni, con abilità e corpo a corpo, per una breve durata",\
            "L'uovo può essere distrutto con abilità e colpi corpo a corpo, anche durante il ritardo: in quel caso muori davvero"\
        ],\
        stats:[\
            {label:"Ricarica",value:"90 secondi"},\
            {label:"Durata",value:"20 secondi"},\
            {label:"Ritardo della rinascita",value:"2 secondi"},\
            {label:"Vita alla rinascita",value:"10% della vita massima"},\
            {label:"Danni inflitti dopo la rinascita",value:"-80% per 7 secondi"},\
            {label:"Salute",value:"18 colpi"}\
        ]}
