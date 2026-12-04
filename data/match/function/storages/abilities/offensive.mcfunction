data modify storage ability_data:offensive skills set value [\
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
            chestItems:{Items:[{Slot:3b,id:"minecraft:white_wool",count:1,components:{"minecraft:custom_name":{"bold":true,"color":"green","italic":false,"text":"Costo di energia"},"minecraft:lore":[[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" 50 Energia"}]],"minecraft:item_model":"experience_bottle"}},{Slot:4b,id:"minecraft:white_wool",count:1,components:{"minecraft:custom_name":{"bold":true,"color":"red","italic":false,"text":"Danno inflitto"},"minecraft:lore":[[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" 12 per biscotto"}]],"minecraft:item_model":"blaze_powder"}},{Slot:5b,id:"minecraft:white_wool",count:1,components:{"minecraft:custom_name":{"bold":true,"color":"dark_aqua","italic":false,"text":"Quantità"},"minecraft:lore":[[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" 7 biscotti"}]],"minecraft:item_model":"prismarine_crystals"}},{Slot:10b,id:"minecraft:white_wool",count:1,components:{"minecraft:custom_name":{"bold":true,"color":"gold","italic":false,"text":"Spara biscotto"},"minecraft:lore":[[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" Spara dei biscotti di fronte a te"}],[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" Infliggono danno ai nemici"}],[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" Hanno uno spread casuale"}]],"minecraft:item_model":"cookie"}},{Slot:12b,id:"minecraft:white_wool",count:1,components:{"minecraft:custom_name":{"bold":true,"color":"dark_aqua","italic":false,"text":"Raggio d'azione"},"minecraft:lore":[[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" 1,5 blocchi"}]],"minecraft:item_model":"splash_potion"}},{Slot:13b,id:"minecraft:white_wool",count:1,components:{"minecraft:custom_name":{"bold":true,"color":"dark_aqua","italic":false,"text":"Distanza percorribile"},"minecraft:lore":[[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" 9 tick"}]],"minecraft:item_model":"saddle"}},{Slot:14b,id:"minecraft:white_wool",count:1,components:{"minecraft:custom_name":{"bold":true,"color":"dark_aqua","italic":false,"text":"Velocità proiettili"},"minecraft:lore":[[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" 17 velocità in aria"}]],"minecraft:item_model":"iron_boots"}},{Slot:21b,id:"minecraft:white_wool",count:1,components:{"minecraft:custom_name":{"bold":true,"color":"dark_aqua","italic":false,"text":"Spread casuale"},"minecraft:lore":[[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" 7° rispetto alla visione"}]],"minecraft:item_model":"tnt"}}]},\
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
            range:0.0f,\
            distance:6f,\
            shape:{stepLength:0.06f,growth:0.0175f,rangeGrowth:0.025f,twist:7.5f,startAngle:198.43f},\
            power:110,\
            blockedReduction:50,\
            slow:40,\
            jumpSlow:40,\
            duration:60\
        },\
        display: {\
            name:"Respiro congelante",\
            item:"packed_ice",\
            chestItems:{Items:[{Slot:3b,id:"minecraft:white_wool",count:1,components:{"minecraft:custom_name":{"bold":true,"color":"green","italic":false,"text":"Costo di energia"},"minecraft:lore":[[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" 90 Energia"}]],"minecraft:item_model":"experience_bottle"}},{Slot:4b,id:"minecraft:white_wool",count:1,components:{"minecraft:custom_name":{"bold":true,"color":"red","italic":false,"text":"Danno inflitto"},"minecraft:lore":[[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" 125 (danno completo)"}],[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" -50% (se ostruito)"}]],"minecraft:item_model":"blaze_powder"}},{Slot:5b,id:"minecraft:white_wool",count:1,components:{"minecraft:custom_name":{"bold":true,"color":"dark_aqua","italic":false,"text":"Effetto lentezza"},"minecraft:lore":[[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" 3 secondi di durata"}],[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"color":"gray","text":" -35% movimento rallentato","bold":false}]],"minecraft:item_model":"snowball"}},{Slot:10b,id:"minecraft:white_wool",count:1,components:{"minecraft:custom_name":{"bold":true,"color":"gold","italic":false,"text":"Respiro di ghiaccio"},"minecraft:lore":[[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" Sferra un cono di ghiaccio di fronte a te"}],[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" Infligge danno e rallenta i nemici"}],[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" Il danno si riduce attraverso le pareti"}]],"minecraft:item_model":"packed_ice"}},{Slot:12b,id:"minecraft:white_wool",count:1,components:{"minecraft:custom_name":{"bold":true,"color":"dark_aqua","italic":false,"text":"Raggio d'azione"},"minecraft:lore":[[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" 0,1 (in partenza)"}],[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","text":" Cresce in base alla distanza"}]],"minecraft:item_model":"splash_potion"}},{Slot:13b,id:"minecraft:white_wool",count:1,components:{"minecraft:custom_name":{"bold":true,"color":"dark_aqua","italic":false,"text":"Distanza percorribile"},"minecraft:lore":[[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" 6 blocchi"}]],"minecraft:item_model":"saddle"}}]},\
        }\
    },\
    {\
        meta: {\
            abilityName:"lightning_strike",\
            abilityType:"offensive",\
            abilityEffect:"damage"\
        },\
        technical: {\
            cost:75,\
            range:3f,\
            power:100,\
            duration:20,\
            charge:20,\
            condition:{raycast:"true",range:24f}\
        },\
        display: {\
            name:"Colpo folgorante",\
            item:"glowstone_dust",\
            chestItems:{Items:[{Slot:3b,id:"minecraft:white_wool",count:1,components:{"minecraft:custom_name":{"bold":true,"color":"green","italic":false,"text":"Costo energia"},"minecraft:lore":[[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" 75 Energia"}]],"minecraft:item_model":"experience_bottle"}},{Slot:4b,id:"minecraft:white_wool",count:1,components:{"minecraft:custom_name":{"bold":true,"color":"red","italic":false,"text":"Danno inflitto"},"minecraft:lore":[[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" 100 danni"}]],"minecraft:item_model":"blaze_powder"}},{Slot:5b,id:"minecraft:white_wool",count:1,components:{"minecraft:custom_name":{"bold":true,"color":"dark_aqua","italic":false,"text":"Raggio d'azione"},"minecraft:lore":[[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" 3 blocchi"}]],"minecraft:item_model":"splash_potion"}},{Slot:10b,id:"minecraft:white_wool",count:1,components:{"minecraft:custom_name":{"bold":true,"color":"gold","italic":false,"text":"Colpo folgorante"},"minecraft:lore":[[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" Crea una zona d'impatto all'estremità della tua linea visiva"}],[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" Dopo un breve intervallo, esplode"}],[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" Infligge danno ed immobilizza per una breve durata"}],[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" Non può andare attraverso i blocchi"}]],"minecraft:item_model":"glowstone_dust"}},{Slot:12b,id:"minecraft:white_wool",count:1,components:{"minecraft:custom_name":{"bold":true,"color":"dark_aqua","italic":false,"text":"Distanza di evocazione"},"minecraft:lore":[[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" 24 blocchi"}]],"minecraft:item_model":"saddle"}},{Slot:13b,id:"minecraft:white_wool",count:1,components:{"minecraft:custom_name":{"bold":true,"color":"dark_aqua","italic":false,"text":"Intervallo d'impatto"},"minecraft:lore":[[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" 1 secondo"}]],"minecraft:item_model":"clock"}},{Slot:14b,id:"minecraft:white_wool",count:1,components:{"minecraft:custom_name":{"bold":true,"color":"dark_aqua","italic":false,"text":"Effetto d'immobilizzazione"},"minecraft:lore":[[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" 1 secondo di durata"}]],"minecraft:item_model":"leather_boots"}}]},\
        }\
    },\
    {\
        meta: {\
            abilityName:"flame_sword",\
            abilityType:"offensive",\
            abilityEffect:"damage"\
        },\
        technical: {\
            cost:80,\
            duration:40,\
            hit:2,\
            max_hit:9,\
            range: 3.0,\
        },\
        display: {\
            name:"Spada di fiamme",\
            item:"blaze_rod",\
            chestItems:{Items:[{Slot:3b,id:"minecraft:white_wool",count:1,components:{"minecraft:custom_name":{"bold":true,"color":"green","italic":false,"text":"Costo di energia"},"minecraft:lore":[[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" 80 Energia"}]],"minecraft:item_model":"experience_bottle"}},{Slot:4b,id:"minecraft:white_wool",count:1,components:{"minecraft:custom_name":{"bold":true,"color":"red","italic":false,"text":"Danno extra"},"minecraft:lore":[[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" +1 per combo"}]],"minecraft:item_model":"blaze_powder"}},{Slot:5b,id:"minecraft:white_wool",count:1,components:{"minecraft:custom_name":{"bold":true,"color":"dark_aqua","italic":false,"text":"Distanza colpi"},"minecraft:lore":[[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" +3 blocchi"}]],"minecraft:item_model":"ender_pearl"}},{Slot:10b,id:"minecraft:white_wool",count:1,components:{"minecraft:custom_name":{"bold":true,"color":"gold","italic":false,"text":"Spada di fuoco"},"minecraft:lore":[[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" I tuoi colpi di spada infliggono danni extra"}],[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" Il danno extra si basa sulla tua combo"}],[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" Aumenta anche la distanza dei tuoi colpi"}],[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" La generazione di energia si ferma durante l'uso"}],[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" L'abilità si può interrompere"}]],"minecraft:item_model":"blaze_rod"}},{Slot:12b,id:"minecraft:white_wool",count:1,components:{"minecraft:custom_name":{"bold":true,"color":"dark_aqua","italic":false,"text":"Condizioni di interruzione"},"minecraft:lore":[[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","italic":false,"text":" 2 colpi di spada subiti"}],[{"bold":true,"color":"dark_gray","italic":false,"text":"➤"},{"bold":false,"color":"gray","text":" 9 colpi di spada inflitti"}],[{"color":"dark_gray","italic":false,"bold":true,"text":"➤"},{"color":"gray","italic":false,"bold":false,"text":" 2 secondi senza infliggere colpi"}]],"minecraft:item_model":"charcoal"}}]},\
            }\
    }\
]