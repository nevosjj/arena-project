##########################################################
## Chiamata da arenaproject:lobby/setup/data (macro     ##
## sulla modalità) || arenaproject:data/maps/2v2        ##
## Mappe della 1v1 in arenaproject:map_data list: una   ##
## voce per mappa, setup ne sceglie una a caso e la     ##
## copia in arenaproject:map_data current               ##
## Coordinate in arenaproject:world, centro 0 20 0      ##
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
        spawn1: "-20 22 0 -90 0", \
        spawn2: "20 22 0 90 0", \
        bars1: "17 22 -1 17 25 1",\
        bars2: "-17 22 -1 -17 25 1",\
        powerup_spawns: ["15 29 0", "-15 29 0"],\
        spectate: "0 33 -22 0 30",\
        ring: {x1:-24,x2:24,z1:-24,z2:24,y:20,height:48},\
        ring_centers: [{x:0,z:17}, {x:0,z:-17}, {x:11,z:0}, {x:-11,z:0}],\
        npcDistance: 2,\
    }, \
    { \
        mapName: "Claydusk", \
        mapItem: "minecraft:red_sandstone", \
        mapStructure: "claydusk",\
        mapBars: "waxed_copper_bars",\
        spawn1: "-21 28 -4 -90 0", \
        spawn2: "21 28 -4 90 0", \
        bars1: "18 28 -2 18 32 -6",\
        bars2: "-18 28 -6 -18 32 -2",\
        powerup_spawns: ["0 24 12", "0 24 -20"],\
        spectate: "0 36 -22 0 30",\
        ring: {x1:-24,x2:24,z1:-24,z2:17,y:20,height:48},\
        ring_centers: [{x:0,z:-9}, {x:0,z:1}, {x:15,z:-20}, {x:-15,z:12}],\
        npcDistance: 2,\
    } \
]