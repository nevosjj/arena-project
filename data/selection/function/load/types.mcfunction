##########################################################
## Chiamata da selection:dialog/load_type               ##
## || pages/hub_random || pages/type, solo se mancano   ##
## Dati fissi dei tipi di abilità per i dialog,         ##
## caricati quando servono e tolti a fine selezione,    ##
## round e partita (selection:phase/clean)              ##
## list[t], t = 1..4 (list[0] vuoto: t parte da 1)      ##
## Codici e campi spiegati in selection/DOCS.txt        ##
##########################################################

data modify storage arenaproject:selection types.list set value [\
    {},\
    {id:"offensive",name:"Offensiva",color:"red",code:2,random:11,base:100,confirm:1100,\
        icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/blaze_powder"}},\
    {id:"utility",name:"Controllo",color:"yellow",code:3,random:12,base:200,confirm:1200,\
        icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/fishing_rod"}},\
    {id:"support",name:"Supporto",color:"green",code:4,random:13,base:300,confirm:1300,\
        icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/totem_of_undying"}},\
    {id:"ultimate",name:"Suprema",color:"gold",code:5,random:14,base:400,confirm:1400,\
        icon:{type:"object",object:"atlas",atlas:"minecraft:items",sprite:"item/nether_star"}}\
]

# Icona del pulsante "Casuale"
data modify storage arenaproject:selection types.random_icon set value {type:"object",object:"atlas",atlas:"minecraft:blocks",sprite:"block/tnt_side"}
