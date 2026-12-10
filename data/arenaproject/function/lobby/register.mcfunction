##########################################################
## Chiamata da #nevlobby:register                       ##
## (nevlobby:load/registry)                             ##
## Iscrive Arena nel registro dei giochi della lobby    ##
## (nevlobby:games list): id, nome, modalità            ##
## modes: players = giocatori per partita,              ##
## quick = 1b se ha la coda rapida                      ##
## api: funzioni che la lobby chiamerà (setup, start,   ##
## close, cleanup_player, on_leave), aggiunte quando    ##
## esistono (divisione di matchmaking:1v1/start)        ##
##########################################################

data modify storage nevlobby:games list append value {\
    id:"arenaproject",\
    name:"Arena Project",\
    modes:[\
        {id:"1v1", name:"1v1", players:2, quick:1b}\
    ],\
    api:{}\
}
