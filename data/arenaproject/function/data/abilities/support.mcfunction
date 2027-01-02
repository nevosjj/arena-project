data modify storage arenaproject:ability_data/support skills set value [\
    {\
        meta: {\
            abilityName:"golden_apple",\
            abilityType:"support",\
            abilityEffect:"heal"\
        },\
        technical: {\
            cooldown:45,\
            range:4,\
            power:180,\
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
                {label:"Ricarica",value:"45 secondi"},\
                {label:"Rigenerazione",value:"180 punti salute"},\
                {label:"Raggio alleati",value:"4 blocchi"}\
            ]\
        }\
    },\
    {\
        meta: {\
            abilityName:"stellar_favor",\
            abilityType:"support",\
            abilityEffect:"buff"\
        },\
        technical: {\
            cooldown:35,\
            delayedCooldown:1b,\
            count:5,\
            power:100,\
            meleePower:100,\
            heal:30,\
            duration:200\
        },\
        display: {\
            name:"Favore Stellare",\
            headName:"ꜰᴀᴠᴏʀᴇ ꜱᴛᴇʟʟᴀʀᴇ",\
            headText:1,\
            item:"nether_star",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/nether_star"},\
            summary:"Delle stelle annullano colpi ed effetti negativi e ti curano",\
            description:[\
                "Delle stelle ti circondano per una breve durata",\
                "Ogni stella annulla un colpo, di spada o di abilità, oppure un effetto negativo",\
                "Un colpo che dà anche un effetto negativo consuma due stelle",\
                "Ogni stella consumata ti cura"\
            ],\
            stats:[\
                {label:"Ricarica",value:"35 secondi, dalla fine dell'effetto"},\
                {label:"Durata",value:"10 secondi"},\
                {label:"Stelle",value:"5"},\
                {label:"Cura per stella",value:"30 punti salute"}\
            ]\
        }\
    },\
    {\
        meta: {\
            abilityName:"power_song",\
            abilityType:"support",\
            abilityEffect:"buff"\
        },\
        technical: {\
            cooldown:37,\
            delayedCooldown:1b,\
            duration:160,\
            barrierPerXp:2,\
            xpSpeed:50,\
            xpBonus:1,\
            speed:0.2f\
        },\
        display: {\
            name:"Canzone del Potere",\
            headName:"ᴄᴀɴᴢᴏɴᴇ ᴅᴇʟ ᴘᴏᴛᴇʀᴇ",\
            headText:1,\
            item:"music_disc_otherside",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/music_disc_otherside"},\
            summary:"Trasformi la tua XP in barriera e potenzi tutta la squadra",\
            description:[\
                "Spendi tutta la tua XP e la trasformi in una barriera, divisa tra i vivi della tua squadra",\
                "Suoni una canzone che dà a tutta la squadra più XP e più velocità",\
                "Finché suona, nessun colpo può respingere te e la tua squadra",\
                "Si attiva anche senza XP, ma non dà barriera",\
                "Se vieni stordito la canzone si interrompe"\
            ],\
            stats:[\
                {label:"Ricarica",value:"37 secondi, dalla fine dell'effetto"},\
                {label:"Durata",value:"8 secondi"},\
                {label:"Barriera",value:"2 punti salute per ogni XP spesa"},\
                {label:"XP passiva",value:"50% più veloce"},\
                {label:"XP in più",value:"1 da ogni fonte"},\
                {label:"Velocità",value:"+20%"},\
                {label:"Resistenza al knockback",value:"100%"}\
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
            cooldown:40,\
            delayedCooldown:1b,\
            range:9f,\
            power:40,\
            duration:160,\
            condition:{raycast:"true",range:5f},\
        },\
        display: {\
            name:"Catena vampirica",\
            headName:"ᴄᴀᴛᴇɴᴀ ᴠᴀᴍᴘɪʀɪᴄᴀ",\
            headText:1,\
            item:"ghast_tear",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/ghast_tear"},\
            summary:"Ti incateni a un nemico e ti curi con il danno che subisce",\
            description:[\
                "Incateni te e un nemico visibile davanti a te",\
                "Il danno che viene inferto sulla vittima ti cura in parte",\
                "La catena si spezza se il nemico si allontana troppo"\
            ],\
            stats:[\
                {label:"Ricarica",value:"40 secondi, dalla fine dell'effetto"},\
                {label:"Gittata d'aggancio",value:"5 blocchi"},\
                {label:"Cura",value:"40% del danno subito dalla vittima"},\
                {label:"Rottura della catena",value:"oltre 9 blocchi"},\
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
            cooldown:50,\
            delayedCooldown:1b,\
            duration:120,\
            power:60,\
            delay:30,\
            health:60,\
            abilityDefense:50,\
            motion:9,\
            range:3f,\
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
                {label:"Ricarica",value:"50 secondi, dalla fine dell'effetto"},\
                {label:"Durata",value:"6 secondi"},\
                {label:"Raggio di mira",value:"3 blocchi"},\
                {label:"Intervallo di sparo",value:"1,5 secondi"},\
                {label:"Cura",value:"60 punti salute per proiettile"},\
                {label:"Velocità proiettili",value:"18 blocchi al secondo"},\
                {label:"Salute",value:"60 punti salute"},\
                {label:"Difesa",value:"50% dai danni abilità"}\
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
            cooldown:42,\
            delayedCooldown:1b,\
            power:30,\
            duration:160\
        },\
        display: {\
            name:"Portale",\
            headName:"ᴘᴏʀᴛᴀʟᴇ",\
            headText:0,\
            recast:{headText:1},\
            item:"clock",\
            icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/clock_00"},\
            summary:"Apri un portale in cui tornare per curarti",\
            cost:["Ricarica: ",{text:"42 secondi",color:"yellow"}],\
            text:[\
                ["Apri un portale dove ti trovi, che dura ",{text:"8 secondi",color:"yellow"},". Riattiva l'abilità per tornarci, da qualsiasi distanza."],\
                ["Al ritorno recuperi ",{text:"30 punti salute",color:"green"}," per ogni secondo in cui è rimasto aperto."]\
            ],\
            details:[\
                ["Se scade prima che tu lo usi, non ti cura"],\
                ["Lo vede solo la tua squadra"],\
                ["Da immobilizzato non puoi aprirlo né tornarci"],\
                ["Se vieni stordito resta aperto, ma devi aspettare per tornarci"],\
                ["La ricarica parte quando si chiude"]\
            ]\
        }\
    }\
]
