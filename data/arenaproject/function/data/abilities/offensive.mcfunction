data modify storage arenaproject:ability_data/offensive skills set value [\
    {\
        meta: {\
            abilityName:"cookie_blaster",\
            abilityType:"offensive",\
            abilityEffect:"damage"\
        },\
        technical: {\
            cost:50,\
            range:1.2f,\
            power:11,\
            distance:9,\
            motion:17,\
            count:7,\
            spread:7\
        },\
        display: {\
            name:"Spara Biscotto",\
            headName:"ꜱᴘᴀʀᴀ ʙɪꜱᴄᴏᴛᴛᴏ",\
            headText:1,\
            item:"cookie",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/cookie"},\
            summary:"Spara una raffica di biscotti a corto raggio",\
            description:[\
                "Spara una raffica di biscotti davanti a te",\
                "Ogni biscotto infligge danno al nemico che colpisce",\
                "I biscotti deviano leggermente in modo casuale"\
            ],\
            stats:[\
                {label:"Costo",value:"50 XP"},\
                {label:"Danno",value:"11 per biscotto"},\
                {label:"Biscotti",value:"7"},\
                {label:"Deviazione",value:"7° rispetto alla visuale"},\
                {label:"Raggio d'impatto",value:"1,2 blocchi"},\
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
            shape:{stepLength:0.06f,growth:0.0175f,rangeGrowth:0.025f,minRange:1.5f,twist:7.5f,startAngle:198.43f},\
            power:110,\
            blockedReduction:50,\
            slow:40,\
            jumpSlow:40,\
            duration:60\
        },\
        display: {\
            name:"Respiro congelante",\
            headName:"ʀᴇꜱᴘɪʀᴏ ᴄᴏɴɢᴇʟᴀɴᴛᴇ",\
            headText:1,\
            item:"ice_ball",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/ice_ball"},\
            summary:"Soffia un cono di ghiaccio che danneggia e rallenta",\
            cost:["Costo: ",{text:"90 XP",color:"aqua"}],\
            text:[\
                ["Soffi un cono di ghiaccio lungo ",{text:"6 blocchi",color:"yellow"},", che infligge ",{text:"110 danni",color:"red"},"."],\
                ["I nemici colpiti subiscono ",{text:"Rallentamento",color:"#7FA6FF",underlined:true,hover_event:{action:"show_text",value:{text:"Riduce la velocità di movimento e l'altezza del salto",color:"gray"}}}," del ",{text:"40%",color:"yellow"}," per ",{text:"3 secondi",color:"yellow"},"."]\
            ],\
            details:[\
                ["Attraverso i muri il danno si dimezza, il Rallentamento no"],\
                ["Parte stretto e si allarga con la distanza, ma colpisce anche chi ti sta addosso"],\
                ["Danneggia le evocazioni, ma non le rallenta"],\
                ["Un altro soffio non somma il Rallentamento: fa ripartire la durata"]\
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
            headName:"ᴢᴀɴɴᴇ ᴄʀᴇᴍɪꜱɪ",\
            headText:1,\
            item:"ominous_bottle",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/ominous_bottle"},\
            summary:"Trasforma l'XP in cariche che potenziano i prossimi colpi di spada",\
            description:[\
                "Spende 25 XP per una carica, poi altre 25 per ogni carica in più che puoi permetterti",\
                "Ogni colpo di spada consuma una carica e infligge anche danno abilità extra, che cresce a ogni colpo",\
                "Finché hai cariche la tua portata e la tua velocità aumentano",\
                "Riattivandola le cariche si ricalcolano e la durata riparte"\
            ],\
            stats:[\
                {label:"Costo",value:"25 XP"},\
                {label:"Cariche extra",value:"una ogni 25 XP che ti restano, in automatico"},\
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
            cost:80,\
            duration:80,\
            power:20,\
            interval:10,\
            range:3f,\
            speed:0.1f,\
            deflectOffset:30\
        },\
        display: {\
            name:"Tornado",\
            headName:"ᴛᴏʀɴᴀᴅᴏ",\
            headText:1,\
            item:"wind_charge",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/wind_charge"},\
            summary:"Evoca un tornado che avanza lentamente e danneggia i nemici",\
            description:[\
                "Evoca un tornado su di te",\
                "Il tornado avanza lentamente",\
                "Danneggia a intervalli i nemici nel suo raggio",\
                "Respinge i proiettili nemici che lo raggiungono",\
                "Segue il terreno e si ferma contro i muri"\
            ],\
            stats:[\
                {label:"Costo",value:"80 XP"},\
                {label:"Danno",value:"20 ogni 0,5 secondi"},\
                {label:"Durata",value:"4 secondi"},\
                {label:"Raggio",value:"3 blocchi"},\
                {label:"Velocità",value:"2 blocchi al secondo"}\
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
            chargeTicks:4,\
            chargeSound:"entity.squid.hurt",\
            chargePitch:1.0f,\
            chargePitchStep:0.2f,\
            durationPerCharge:20,\
            interval:2,\
            power:4,\
            motion:16,\
            distance:5,\
            spread:12,\
            range:1.2f,\
            rainbowHits:10\
        },\
        display: {\
            name:"Sputo di seppia",\
            headName:"ꜱᴘᴜᴛᴏ ᴅɪ ꜱᴇᴘᴘɪᴀ",\
            headText:1,\
            item:"ink_sac",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/ink_sac"},\
            summary:"Tieni premuto per caricare, rilascia per spruzzare inchiostro",\
            description:[\
                "Tieni premuto per accumulare cariche e spendere XP",\
                "Al rilascio spruzzi inchiostro",\
                "La durata aumenta in base alle tue cariche",\
                "Dopo abbastanza colpi a segno si potenzia",\
                "Il potenziamento trasforma i danni abilità in danni puri",\
                "Durante l'uso, la generazione passiva di XP si ferma"\
            ],\
            stats:[\
                {label:"Costo",value:"20 XP per carica"},\
                {label:"Cariche massime",value:"5"},\
                {label:"Tempo di carica",value:"una ogni 0,2 secondi"},\
                {label:"Durata",value:"1 secondo per carica"},\
                {label:"Danno",value:"4 ogni 0,1 secondi"},\
                {label:"Gittata",value:"8 blocchi"},\
                {label:"Deviazione",value:"12° rispetto alla visuale"},\
                {label:"Potenziamento",value:"dopo 10 colpi a segno sui giocatori"}\
            ]\
        }\
    },\
    {\
        meta: {\
            abilityName:"burning_breath",\
            abilityType:"offensive",\
            abilityEffect:"damage"\
        },\
        technical: {\
            cost:70,\
            distance:6f,\
            shape:{stepLength:0.06f,growth:0.0175f,rangeGrowth:0.025f,minRange:1.5f,twist:7.5f,startAngle:198.43f},\
            power:80,\
            blockedReduction:50,\
            duration:40,\
            interval:10,\
            areaPower:10,\
            healCut:30,\
            burnDuration:40,\
            refresh:10\
        },\
        display: {\
            name:"Respiro ustionante",\
            headName:"ʀᴇꜱᴘɪʀᴏ ᴜꜱᴛɪᴏɴᴀɴᴛᴇ",\
            headText:1,\
            item:"blaze_powder",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/blaze_powder"},\
            summary:"Soffia un cono di cenere che prende fuoco e riduce le cure dei nemici",\
            description:[\
                "Soffia un cono di cenere davanti a te, che si allarga con la distanza e infligge danno",\
                "Subito dopo le fiamme percorrono la cenere e la tengono accesa",\
                "Chi sta nelle fiamme subisce danno e si ustiona: le cure che riceve sono ridotte",\
                "Danno e ustione si riducono se il nemico è coperto da un muro"\
            ],\
            stats:[\
                {label:"Costo",value:"70 XP"},\
                {label:"Distanza",value:"6 blocchi"},\
                {label:"Danno",value:"80"},\
                {label:"Danno delle fiamme",value:"20 al secondo"},\
                {label:"Durata delle fiamme",value:"2 secondi"},\
                {label:"Ustione",value:"-30% alle cure ricevute per 2 secondi"},\
                {label:"Danno e ustione se coperto",value:"-50%"}\
            ]\
        }\
    },\
    {\
        meta: {\
            abilityName:"melon_cannon",\
            abilityType:"offensive",\
            abilityEffect:"damage"\
        },\
        technical: {\
            cost:60,\
            power:80,\
            bouncePower:15,\
            maxBounces:2,\
            motion:12,\
            lift:150,\
            gravity:30,\
            bounce:70,\
            duration:60,\
            range:1.2f,\
            sliceXp:2,\
            sliceDuration:200,\
            sliceRange:1.3f\
        },\
        display: {\
            name:"Cannone di Meloni",\
            headName:"ᴄᴀɴɴᴏɴᴇ ᴅɪ ᴍᴇʟᴏɴɪ",\
            headText:1,\
            item:"melon",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:blocks",sprite:"block/melon_side"},\
            summary:"Lancia un melone che rimbalza e fa più danno a ogni sponda",\
            description:[\
                "Lancia un melone che vola ad arco e si rompe sul primo nemico che colpisce",\
                "Ogni rimbalzo su un muro aumenta il danno, quelli a terra e sul soffitto no",\
                "Dopo i rimbalzi massimi, al muro successivo si rompe",\
                "Quando si rompe, anche a vuoto, lascia a terra delle angurie",\
                "Le angurie danno XP a chi le raccoglie nella tua squadra"\
            ],\
            stats:[\
                {label:"Costo",value:"60 XP"},\
                {label:"Danno",value:"80"},\
                {label:"Danno per rimbalzo",value:"+15"},\
                {label:"Rimbalzi massimi",value:"2"},\
                {label:"Durata del volo",value:"3 secondi"},\
                {label:"Velocità",value:"24 blocchi al secondo"},\
                {label:"Angurie",value:"3, da 2 XP l'una"},\
                {label:"Durata delle angurie",value:"10 secondi"}\
            ]\
        }\
    }\
]
