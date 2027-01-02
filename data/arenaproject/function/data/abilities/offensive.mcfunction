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
            cost:["Costo: ",{text:"50 XP",color:"aqua"}],\
            text:[\
                ["Spari ",{text:"7 biscotti",color:"yellow"}," davanti a te. Ognuno infligge ",{text:"11 danni",color:"red"}," al nemico che colpisce."]\
            ],\
            details:[\
                ["Se vanno tutti a segno infliggono ",{text:"77 danni",color:"red"}],\
                ["Deviano a caso di ",{text:"7°",color:"yellow"},": da vicino ne colpisci di più"],\
                ["Si rompono sul primo nemico o blocco che toccano"]\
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
            cost:["Costo: ",{text:"25 XP per carica",color:"aqua"}],\
            text:[\
                ["Trasformi la tua XP in cariche, fino a ",{text:"4",color:"yellow"},". Per ",{text:"3 secondi",color:"yellow"}," ogni colpo di spada ne consuma una e infligge da ",{text:"20",color:"red"}," a ",{text:"32 danni",color:"red"}," in più."],\
                ["Finché hai cariche hai ",{text:"1 blocco",color:"yellow"}," di portata e il ",{text:"10%",color:"yellow"}," di velocità in più."]\
            ],\
            details:[\
                ["Compra da sola tutte le cariche che puoi permetterti"],\
                ["Il danno in più cresce a ogni colpo: ",{text:"20, 24, 28, 32",color:"red"}],\
                ["Quando il tempo finisce, le cariche rimaste si perdono"],\
                ["Riattivandola le cariche si ricalcolano e il tempo riparte: non si sommano"],\
                ["Funziona anche sulle evocazioni"],\
                ["Un colpo parato da Disarmo non consuma la carica"]\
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
            cost:["Costo: ",{text:"80 XP",color:"aqua"}],\
            text:[\
                ["Evochi un tornado che avanza lentamente per ",{text:"4 secondi",color:"yellow"}," e infligge ",{text:"20 danni",color:"red"}," ogni ",{text:"0,5 secondi",color:"yellow"}," ai nemici entro ",{text:"3 blocchi",color:"yellow"},"."],\
                ["Respinge i proiettili nemici."]\
            ],\
            details:[\
                ["Respinge anche il Ragno madre mentre salta"],\
                ["Segue il terreno. Contro un muro si ferma, ma continua a fare danno"],\
                ["Avanza di ",{text:"2 blocchi",color:"yellow"}," al secondo"],\
                ["Il primo danno arriva dopo ",{text:"0,5 secondi",color:"yellow"}]\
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
            cost:["Costo: ",{text:"20 XP per carica",color:"aqua"}],\
            text:[\
                ["Tieni premuto per caricare, fino a ",{text:"5 cariche",color:"yellow"},". Al rilascio spruzzi inchiostro per ",{text:"1 secondo",color:"yellow"}," a carica, che infligge ",{text:"4 danni",color:"red"}," ogni ",{text:"0,1 secondi",color:"yellow"},"."],\
                ["Dopo ",{text:"10 colpi a segno",color:"yellow"}," infligge ",{text:"danni puri",color:"white",underlined:true,hover_event:{action:"show_text",value:{text:"Ignorano le difese e la Barriera",color:"gray"}}},"."]\
            ],\
            details:[\
                ["Se vieni stordito o disarmato si interrompe, e l'XP spesa non torna"],\
                ["Mentre carichi e spruzzi non generi XP passiva"],\
                ["Arriva a ",{text:"8 blocchi",color:"yellow"}," e segue il tuo sguardo"],\
                ["Carichi una volta ogni ",{text:"0,2 secondi",color:"yellow"}],\
                ["I colpi sulle evocazioni e quelli parati non contano per i danni puri"]\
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
            cost:["Costo: ",{text:"70 XP",color:"aqua"}],\
            text:[\
                ["Soffi un cono di cenere lungo ",{text:"6 blocchi",color:"yellow"},", che infligge ",{text:"80 danni",color:"red"}," e poi brucia per ",{text:"2 secondi",color:"yellow"},"."],\
                ["Le fiamme infliggono ",{text:"10 danni",color:"red"}," ogni ",{text:"0,5 secondi",color:"yellow"}," e ",{text:"Ustione",color:"#E8743B",underlined:true,hover_event:{action:"show_text",value:{text:"Riduce tutte le cure che ricevi. Non fa danno",color:"gray"}}},": ",{text:"30%",color:"yellow"}," di cure in meno per ",{text:"2 secondi",color:"yellow"},"."]\
            ],\
            details:[\
                ["Attraverso i muri danno e Ustione si dimezzano"],\
                ["Ogni colpo delle fiamme fa ripartire la durata dell'Ustione"],\
                ["Le fiamme restano dove hai soffiato, anche se ti sposti"],\
                ["Le evocazioni subiscono solo il danno iniziale"]\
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
            cost:["Costo: ",{text:"60 XP",color:"aqua"}],\
            text:[\
                ["Lanci un melone ad arco, che infligge ",{text:"80 danni",color:"red"}," al primo nemico che colpisce. Ogni rimbalzo su un muro aggiunge ",{text:"15 danni",color:"red"},", fino a ",{text:"2 rimbalzi",color:"yellow"},"."],\
                ["Quando si rompe lascia ",{text:"3 angurie",color:"yellow"},": ognuna dà ",{text:"2 XP",color:"aqua"}," a chi la raccoglie nella tua squadra."]\
            ],\
            details:[\
                ["Si rompe al terzo muro o dopo ",{text:"3 secondi",color:"yellow"}],\
                ["I rimbalzi a terra e sul soffitto non aumentano il danno"],\
                ["Le angurie cadono anche se va a vuoto, e restano a terra per ",{text:"10 secondi",color:"yellow"}],\
                ["Con ",{text:"100 XP",color:"aqua"}," non puoi raccoglierle"]\
            ]\
        }\
    }\
]
