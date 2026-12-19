##########################################################
## Chiamata da arenaproject:lobby/setup/data (macro     ##
## sulla modalità) || arenaproject:data/maps/2v2        ##
## Mappe della 1v1 in arenaproject:map_data list: una   ##
## voce per mappa, setup ne sceglie una a caso e la     ##
## copia in arenaproject:map_data current               ##
## spawn1, spawn2: stanza di spawn delle squadre 1 e 2  ##
## (in 2v2 i due alleati partono dallo stesso punto)    ##
## mapItem: icona della mappa, non ancora usata (per la ##
## scelta della mappa nelle custom)                     ##
##########################################################

data modify storage arenaproject:map_data list set value [\
    { \
        mapName: "Oshanbridges", \
        mapItem: "minecraft:prismarine", \
        mapStructure: "oshanbridges",\
        mapBars: "waxed_oxidized_copper_bars",\
        spawn1: "94 -28 24 -90 0", \
        spawn2: "134 -28 24 90 0", \
        bars1: "131 -28 23 131 -25 25",\
        bars2: "97 -28 23 97 -25 25",\
        powerup_spawns: ["129 -21 24", "99 -21 24"],\
        spectate: "114 -17 2 0 30",\
        ring: {x1:90,x2:138,z1:0,z2:48,y:-30,height:48},\
        ring_centers: [{x:114,z:41}, {x:114,z:7}, {x:125,z:24}, {x:103,z:24}],\
        npcDistance: 2,\
    }, \
    { \
        mapName: "Claydusk", \
        mapItem: "minecraft:red_sandstone", \
        mapStructure: "claydusk",\
        mapBars: "waxed_copper_bars",\
        spawn1: "93 -22 20 -90 0", \
        spawn2: "135 -22 20 90 0", \
        bars1: "132 -22 22 132 -18 18",\
        bars2: "96 -22 18 96 -18 22",\
        powerup_spawns: ["114 -26 36", "114 -26 4"],\
        spectate: "114 -14 2 0 30",\
        ring: {x1:90,x2:138,z1:0,z2:41,y:-30,height:48},\
        ring_centers: [{x:114,z:15}, {x:114,z:25}, {x:129,z:4}, {x:99,z:36}],\
        npcDistance: 2,\
    } \
]