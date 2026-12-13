#####################################################################
## Chiamata da arenaproject:lobby/setup                            ##
## Crea il recorder vuoto della partita                            ##
## rounds: un elemento per round (arenaproject:recording/rounds/*) ##
## round_count, rounds_seconds: solo per i calcoli,                ##
## rimossi prima del salvataggio                                   ##
#####################################################################

data modify storage arenaproject:match_recorder actual_match \
    set value \
    {\
        type:"",\
        map:"",\
        duration:{m:0,s:0},\
        avg_round:{m:0,s:0},\
        round_count:0,\
        rounds_seconds:0,\
        rounds:[],\
        players:[]\
        }
