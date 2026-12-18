data modify storage arenaproject:ability_data/ultimate skills set value [\
    {\
        meta: {\
            abilityName:"broodmother",\
            abilityType:"ultimate",\
            abilityEffect:"damage"\
        },\
        technical: {\
            cooldown:75,\
            condition:{raycast:"true",range:10f},\
            power:18,\
            poison:1b,\
            poisonDuration:60,\
            jumpInterval:20,\
            jumpMotion:8,\
            jumpPitch:-30,\
            range:1.6f,\
            ignoreSummons:1b,\
            health:9,\
            healthType:"hits",\
            width:1.5f,\
            height:1.0f,\
            mob:"spider",\
            scale:1.0f,\
            spawnScale:0.35f,\
            childPower:6,\
            childHealth:3,\
            childJumpSpeed:100,\
            childRange:1.0f,\
            childWidth:0.6f,\
            childHeight:0.45f,\
            childMob:"cave_spider",\
            childScale:0.5f,\
            childLaunch:8\
        },\
        display: {\
            name:"Ragno madre",\
            item:"spider_spawn_egg",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/spider_spawn_egg"},\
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
            ]\
        }\
    },\
    {\
        meta: {\
            abilityName:"phoenix_egg",\
            abilityType:"ultimate",\
            abilityEffect:"buff"\
        },\
        technical: {\
            cooldown:90,\
            duration:400,\
            health:18,\
            healthType:"hits",\
            width:0.85f,\
            height:1.25f,\
            rebirthDelay:41,\
            rebirthHealth:10,\
            weaknessPower:80,\
            weaknessDuration:140\
        },\
        display: {\
            name:"Uovo di fenice",\
            item:"gunpowder",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/gunpowder"},\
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
            ]\
        }\
    },\
    {\
        meta: {\
            abilityName:"cactus_shield",\
            abilityType:"ultimate",\
            abilityEffect:"buff"\
        },\
        technical: {\
            cooldown:70,\
            duration:240,\
            readyDelay:80,\
            absorb:50,\
            growth:5,\
            maxSpines:200,\
            range:5\
        },\
        display: {\
            name:"Scudo cactus",\
            item:"cactus",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:blocks",sprite:"block/cactus_side"},\
            summary:"Trasforma in spine parte dei danni che subisci, poi sparale tutte insieme",\
            description:[\
                "Ti ricopri di spine per una durata: subisci meno danni, e la parte assorbita le fa crescere",\
                "Le spine crescono lentamente anche da sole, fino a un massimo",\
                "Quando ti sboccia un fiore sulla testa, riattiva l'abilità per sparare le spine ai nemici vicini",\
                "Più sono cresciute, più danni infliggono. Alla fine della durata partono da sole",\
                "I danni puri ignorano lo scudo e non fanno crescere le spine",\
                "Se muori prima di spararle, le spine si perdono"\
            ],\
            stats:[\
                {label:"Ricarica",value:"70 secondi"},\
                {label:"Durata",value:"12 secondi"},\
                {label:"Danni assorbiti",value:"50%, abilità e corpo a corpo"},\
                {label:"Crescita delle spine",value:"10 danni al secondo"},\
                {label:"Danno massimo",value:"200"},\
                {label:"Fiore",value:"dopo 4 secondi"},\
                {label:"Raggio",value:"5 blocchi"}\
            ]\
        }\
    }\
]
