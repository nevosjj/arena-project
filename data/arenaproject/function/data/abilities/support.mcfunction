data modify storage arenaproject:ability_data/support skills set value [\
    {\
        meta: {\
            abilityName:"golden_apple",\
            abilityType:"support",\
            abilityEffect:"heal"\
        },\
        technical: {\
            cooldown:25,\
            range:4,\
            power:250,\
            regen_heal:1b\
        },\
        display: {\
            name:"Mela dorata",\
            headName:"ᴍᴇʟᴀ ᴅᴏʀᴀᴛᴀ",\
            headText:1,\
            item:"golden_apple",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/golden_apple"},\
            summary:"Ti dà Rigenerazione e ti toglie i depotenziamenti",\
            description:[\
                "Consumi una mela dorata che ti dà Rigenerazione",\
                "L'effetto si applica anche agli alleati vicini",\
                "Rimuove i depotenziamenti"\
            ],\
            stats:[\
                {label:"Ricarica",value:"25 secondi"},\
                {label:"Rigenerazione",value:"250 punti salute"},\
                {label:"Raggio alleati",value:"4 blocchi"}\
            ]\
        }\
    },\
    {\
        meta: {\
            abilityName:"bone_shield",\
            abilityType:"support",\
            abilityEffect:"buff"\
        },\
        technical: {\
            cooldown:30,\
            delayedCooldown:1b,\
            count:6,\
            power:100,\
            meleePower:0,\
            heal:25,\
            duration:200\
        },\
        display: {\
            name:"Scudo osseo",\
            headName:"ꜱᴄᴜᴅᴏ ᴏꜱꜱᴇᴏ",\
            headText:1,\
            item:"bone",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/bone"},\
            summary:"Dei teschi ti proteggono dalle abilità e ti curano",\
            description:[\
                "Dei teschi ti circondano per una breve durata",\
                "Annullano i danni delle abilità che subisci",\
                "Ogni colpo subito consuma un teschio e ti cura"\
            ],\
            stats:[\
                {label:"Ricarica",value:"30 secondi, dalla fine dell'effetto"},\
                {label:"Durata",value:"10 secondi"},\
                {label:"Teschi",value:"6"},\
                {label:"Riduzione danni abilità",value:"100%"},\
                {label:"Cura per teschio",value:"25 punti salute"}\
            ]\
        }\
    },\
    {\
        meta: {\
            abilityName:"vampiric_chain",\
            abilityType:"support",\
            abilityEffect:"heal"\
        },\
        technical: {\
            cooldown:20,\
            delayedCooldown:1b,\
            range:10f,\
            power:50,\
            duration:160,\
            condition:{raycast:"true",range:5f},\
        },\
        display: {\
            name:"Catena vampirica",\
            headName:"ᴄᴀᴛᴇɴᴀ ᴠᴀᴍᴘɪʀɪᴄᴀ",\
            headText:1,\
            item:"ghast_tear",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/ghast_tear"},\
            summary:"Ti incateni a un nemico e ti curi col danno che gli infliggi",\
            description:[\
                "Incateni te e un nemico visibile davanti a te",\
                "Ti curi di una parte del danno che infliggi al bersaglio",\
                "La catena si spezza se il nemico si allontana troppo"\
            ],\
            stats:[\
                {label:"Ricarica",value:"20 secondi, dalla fine dell'effetto"},\
                {label:"Gittata d'aggancio",value:"5 blocchi"},\
                {label:"Cura",value:"50% del danno inflitto"},\
                {label:"Rottura della catena",value:"oltre 10 blocchi"},\
                {label:"Durata",value:"8 secondi"}\
            ]\
        }\
    },\
    {\
        meta: {\
            abilityName:"regen_dispenser",\
            abilityType:"support",\
            abilityEffect:"buff",\
        },\
        technical: {\
            cooldown:20,\
            delayedCooldown:1b,\
            duration:200,\
            power:80,\
            delay:50,\
            health:7,\
            healthType:"hits",\
            motion:9,\
            range:7f,\
            projectileRange:1.3f,\
            distance:15,\
            width:0.5f,\
            height:0.5\
        },\
        display: {\
            name:"Distributore rigenerativo",\
            headName:"ᴅɪꜱᴛʀɪʙᴜᴛᴏʀᴇ ʀɪɢᴇɴᴇʀᴀᴛɪᴠᴏ",\
            headText:1,\
            item:"dispenser",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:blocks",sprite:"block/dispenser_front"},\
            summary:"Evoca un distributore che spara proiettili curativi",\
            description:[\
                "Evoca un distributore volante che mira all'alleato più vicino",\
                "Spara periodicamente un proiettile che cura il primo alleato che colpisce",\
                "Può essere distrutto da abilità e colpi di spada"\
            ],\
            stats:[\
                {label:"Ricarica",value:"20 secondi, dalla fine dell'effetto"},\
                {label:"Durata",value:"10 secondi"},\
                {label:"Raggio di mira",value:"7 blocchi"},\
                {label:"Intervallo di sparo",value:"2,5 secondi"},\
                {label:"Cura",value:"80 punti salute per proiettile"},\
                {label:"Velocità proiettili",value:"9"},\
                {label:"Salute",value:"7 colpi"}\
            ]\
        }\
    },\
    {\
        meta: {\
            abilityName:"portal",\
            abilityType:"support",\
            abilityEffect:"movement"\
        },\
        technical: {\
            cooldown:26,\
            delayedCooldown:1b,\
            power:20,\
            duration:200\
        },\
        display: {\
            name:"Portale",\
            headName:"ᴘᴏʀᴛᴀʟᴇ",\
            headText:0,\
            recast:{headText:1},\
            item:"clock",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/clock_00"},\
            summary:"Apri un portale in cui tornare per curarti",\
            description:[\
                "Generi un portale sulla tua posizione, visibile solo alla tua squadra",\
                "Riattiva l'abilità per tornarci, da qualsiasi distanza",\
                "Al teletrasporto, ti curi",\
                "La cura aumenta in base al tempo di permanenza del portale",\
                "Se scade senza utilizzo, non conferisce nulla"\
            ],\
            stats:[\
                {label:"Ricarica",value:"26 secondi, dalla fine dell'effetto"},\
                {label:"Durata",value:"10 secondi"},\
                {label:"Cura",value:"20 punti salute per ogni secondo di apertura"}\
            ]\
        }\
    }\
]
