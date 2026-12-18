data modify storage arenaproject:ability_data/offensive skills set value [\
    {\
        meta: {\
            abilityName:"cookie_blaster",\
            abilityType:"offensive",\
            abilityEffect:"damage"\
        },\
        technical: {\
            cost:50,\
            range:1.5f,\
            power:11,\
            distance:9,\
            motion:17,\
            count:7,\
            spread:7\
        },\
        display: {\
            name:"Spara Biscotto",\
            item:"cookie",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/cookie"},\
            summary:"Spara una raffica di biscotti a corto raggio",\
            description:[\
                "Spara una raffica di biscotti davanti a te",\
                "Ogni biscotto infligge danno al nemico che colpisce",\
                "I biscotti deviano leggermente in modo casuale"\
            ],\
            stats:[\
                {label:"Costo",value:"50 energia"},\
                {label:"Danno",value:"11 per biscotto"},\
                {label:"Biscotti",value:"7"},\
                {label:"Deviazione",value:"7° rispetto alla visuale"},\
                {label:"Raggio d'impatto",value:"1,5 blocchi"},\
                {label:"Durata del volo",value:"9 tick"},\
                {label:"Velocità",value:"17"}\
            ]\
        }\
    },\
    {\
        meta: {\
            abilityName:"freeze_breath",\
            abilityType:"offensive",\
            abilityEffect:"damage"\
        },\
        technical: {\
            cost:90,\
            distance:6f,\
            shape:{stepLength:0.06f,growth:0.0175f,rangeGrowth:0.025f,minRange:0.5f,twist:7.5f,startAngle:198.43f},\
            power:110,\
            blockedReduction:50,\
            slow:40,\
            jumpSlow:40,\
            duration:60\
        },\
        display: {\
            name:"Respiro congelante",\
            item:"packed_ice",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:blocks",sprite:"block/packed_ice"},\
            summary:"Soffia un cono di ghiaccio che danneggia e rallenta",\
            description:[\
                "Soffia un cono di ghiaccio davanti a te, che si allarga con la distanza",\
                "Infligge danno e rallenta i nemici colpiti",\
                "Il danno si riduce se il nemico è coperto da un muro"\
            ],\
            stats:[\
                {label:"Costo",value:"90 energia"},\
                {label:"Distanza",value:"6 blocchi"},\
                {label:"Danno",value:"110"},\
                {label:"Rallentamento",value:"-40% movimento e salto per 3 secondi"},\
                {label:"Danno se coperto",value:"-50%"}\
            ]\
        }\
    },\
    {\
        meta: {\
            abilityName:"crimson_fangs",\
            abilityType:"offensive",\
            abilityEffect:"damage"\
        },\
        technical: {\
            cost:25,\
            chargeCost:25,\
            maxCharges:4,\
            duration:60,\
            powers:[20,24,28,32],\
            speed:0.1f,\
            range:1.0f\
        },\
        display: {\
            name:"Zanne cremisi",\
            item:"crimson_roots",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:blocks",sprite:"block/crimson_roots"},\
            summary:"Trasforma l'energia in cariche che potenziano i prossimi colpi di spada",\
            description:[\
                "Spende 25 energia per una carica, poi altre 25 per ogni carica in più che puoi permetterti",\
                "Ogni colpo di spada consuma una carica e infligge anche danno abilità extra, che cresce a ogni colpo",\
                "Finché hai cariche la tua portata e la tua velocità aumentano",\
                "Riattivandola le cariche si ricalcolano e la durata riparte"\
            ],\
            stats:[\
                {label:"Costo",value:"25 energia"},\
                {label:"Cariche extra",value:"una ogni 25 energia rimasta, in automatico"},\
                {label:"Cariche massime",value:"4"},\
                {label:"Danno per carica",value:"+20, +24, +28, +32 (abilità)"},\
                {label:"Durata",value:"3 secondi, poi le cariche rimaste si perdono"},\
                {label:"Portata",value:"+1 blocco"},\
                {label:"Velocità",value:"+10%"}\
            ]\
        }\
    },\
    {\
        meta: {\
            abilityName:"tornado",\
            abilityType:"offensive",\
            abilityEffect:"damage"\
        },\
        technical: {\
            cost:75,\
            duration:80,\
            power:20,\
            interval:10,\
            range:3f,\
            speed:0.05f,\
            deflectOffset:30\
        },\
        display: {\
            name:"Tornado",\
            item:"wind_charge",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/wind_charge"},\
            summary:"Evoca un tornado che avanza lentamente e danneggia i nemici",\
            description:[\
                "Evoca un tornado davanti a te, che avanza lentamente nella direzione in cui guardi",\
                "Danneggia a intervalli i nemici nel suo raggio",\
                "Respinge i proiettili nemici che lo raggiungono",\
                "Segue il terreno e si ferma contro i muri"\
            ],\
            stats:[\
                {label:"Costo",value:"75 energia"},\
                {label:"Danno",value:"20 ogni 0,5 secondi"},\
                {label:"Durata",value:"4 secondi"},\
                {label:"Raggio",value:"3 blocchi"},\
                {label:"Velocità",value:"1 blocco al secondo"}\
            ]\
        }\
    },\
    {\
        meta: {\
            abilityName:"squid_ink",\
            abilityType:"offensive",\
            abilityEffect:"damage"\
        },\
        technical: {\
            cost:20,\
            chargeCost:20,\
            maxCharges:5,\
            chargeTicks:8,\
            chargeSound:"entity.squid.hurt",\
            chargePitch:1.0f,\
            chargePitchStep:0.2f,\
            durationPerCharge:20,\
            interval:2,\
            power:4,\
            motion:18,\
            distance:3,\
            spread:5,\
            range:1.1f,\
            rainbowHits:10\
        },\
        display: {\
            name:"Sputo di seppia",\
            item:"ink_sac",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/ink_sac"},\
            summary:"Tieni premuto per caricare, rilascia per spruzzare inchiostro",\
            description:[\
                "Tieni premuto per accumulare cariche: più ne hai, più dura lo spruzzo",\
                "Al rilascio spruzzi inchiostro dove guardi",\
                "Dopo abbastanza colpi a segno diventa arcobaleno e infligge danni puri, che ignorano difese e barriera",\
                "Finché la usi l'energia non si rigenera col tempo, e se vieni stordito si interrompe"\
            ],\
            stats:[\
                {label:"Costo",value:"20 energia per carica"},\
                {label:"Cariche massime",value:"5"},\
                {label:"Tempo di carica",value:"una ogni 0,4 secondi"},\
                {label:"Durata",value:"1 secondo per carica"},\
                {label:"Danno",value:"4 ogni 0,1 secondi"},\
                {label:"Gittata",value:"6 blocchi"},\
                {label:"Deviazione",value:"5° rispetto alla visuale"},\
                {label:"Arcobaleno",value:"dopo 10 colpi a segno sui giocatori"}\
            ]\
        }\
    }\
]
