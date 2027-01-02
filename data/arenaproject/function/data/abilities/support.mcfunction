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
            cost:["Ricarica: ",{text:"45 secondi",color:"yellow"}],\
            text:[\
                ["Tu e gli alleati entro ",{text:"4 blocchi",color:"yellow"}," ottenete ",{text:"Rigenerazione",color:"#F58AC0",underlined:true,hover_event:{action:"show_text",value:{text:"Recuperi vita un po' alla volta. Ogni colpo che subisci te ne toglie una parte",color:"gray"}}}," per ",{text:"180 punti salute",color:"green"}," e perdete tutti i ",{text:"depotenziamenti",color:"#C58BD9",underlined:true,hover_event:{action:"show_text",value:{text:"Rallentamento, Immobilizzazione, Stordimento, Disarmo, Veleno, Debolezza e Ustione",color:"gray"}}},"."]\
            ],\
            details:[\
                ["Da stordito non puoi usarla, ma quella di un alleato ti libera"],\
                ["Chi è disarmato riprende subito la spada"],\
                ["Si somma alla Rigenerazione che hai già"]\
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
            cost:["Ricarica: ",{text:"35 secondi",color:"yellow"}],\
            text:[\
                [{text:"5 stelle",color:"yellow"}," ti circondano per ",{text:"10 secondi",color:"yellow"},". Ognuna annulla un colpo o un effetto negativo, e ti cura di ",{text:"30 punti salute",color:"green"},"."]\
            ],\
            details:[\
                ["Un colpo che dà anche un effetto negativo consuma due stelle"],\
                ["Non ferma i danni puri, il Danno Anello e il Veleno che hai già addosso"],\
                ["Gli effetti negativi che hai già quando la attivi restano"],\
                ["La ricarica parte quando finiscono le stelle o il tempo"]\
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
            cost:["Ricarica: ",{text:"37 secondi",color:"yellow"}],\
            text:[\
                ["Spendi tutta la tua XP: ogni punto diventa ",{text:"2 punti salute",color:"green"}," di ",{text:"Barriera",color:"#FFE9A8",underlined:true,hover_event:{action:"show_text",value:{text:"Subisce i danni al posto tuo, tranne i danni puri e il Danno Anello",color:"gray"}}},", divisi tra i vivi della tua squadra."],\
                ["Per ",{text:"8 secondi",color:"yellow"}," la squadra ha il ",{text:"20%",color:"yellow"}," di velocità in più, genera XP passiva il ",{text:"50%",color:"aqua"}," più in fretta e ottiene ",{text:"1 XP",color:"aqua"}," in più ogni volta."]\
            ],\
            details:[\
                ["Se vieni stordito la canzone si interrompe, ma la Barriera resta"],\
                ["Finché suona, nessun colpo può respingere la tua squadra"],\
                ["L'XP in più vale per quella passiva, i colpi di spada e le combo"],\
                ["Si attiva anche senza XP, ma non dà Barriera"],\
                ["Due canzoni nella stessa squadra non si sommano"],\
                ["La ricarica parte quando la canzone finisce"]\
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
            cost:["Ricarica: ",{text:"40 secondi",color:"yellow"}],\
            text:[\
                ["Ti incateni per ",{text:"8 secondi",color:"yellow"}," a un nemico visibile entro ",{text:"5 blocchi",color:"yellow"}," e ti curi del ",{text:"40% del danno",color:"green"}," che subisce."]\
            ],\
            details:[\
                ["Si spezza se il nemico si allontana oltre ",{text:"9 blocchi",color:"yellow"}],\
                ["Conta il danno di chiunque, anche dei tuoi alleati"],\
                ["Il danno assorbito da una Barriera non ti cura"],\
                ["Una volta agganciata, i muri non la spezzano"],\
                ["La ricarica parte quando la catena finisce"]\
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
            cost:["Ricarica: ",{text:"50 secondi",color:"yellow"}],\
            text:[\
                ["Evochi un distributore volante per ",{text:"6 secondi",color:"yellow"},". Ogni ",{text:"1,5 secondi",color:"yellow"}," spara all'alleato più vicino entro ",{text:"3 blocchi",color:"yellow"},", te compreso, e lo cura di ",{text:"60 punti salute",color:"green"},"."]\
            ],\
            details:[\
                ["Il proiettile cura il primo alleato che tocca"],\
                ["Attraversa i nemici, ma si ferma contro i muri"],\
                ["Ha ",{text:"60 punti salute",color:"yellow"}," e dimezza i danni abilità: i nemici possono distruggerlo"],\
                ["Se non c'è nessuno nel raggio, aspetta e spara appena arriva qualcuno"],\
                ["La ricarica parte quando sparisce"]\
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
