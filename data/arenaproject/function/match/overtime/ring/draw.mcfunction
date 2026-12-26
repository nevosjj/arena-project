################################################################
## Chiamata da arenaproject:match/overtime/ring/start|step    ##
## Calcola misure e posizioni delle pareti dalle distanze     ##
## (w, e, n, s, in quarti di blocco) e le passa a ring/walls. ##
## pw e pn hanno già il segno (ovest e nord: negativi).       ##
## Lo sfondo di un testo " " misura 1/8 x 1/4 di blocco: per  ##
## un lato lungo L la scala è 8L, in altezza 4H. Non è        ##
## centrato: va da -0,4L a 0,6L, da qui i valori di text/*    ##
## (in quarantesimi di blocco)                                ##
################################################################

execute store result storage arenaproject:game_memory ring.pw double -0.25 run data get storage arenaproject:game_memory ring.w
execute store result storage arenaproject:game_memory ring.pe double 0.25 run data get storage arenaproject:game_memory ring.e
execute store result storage arenaproject:game_memory ring.pn double -0.25 run data get storage arenaproject:game_memory ring.n
execute store result storage arenaproject:game_memory ring.ps double 0.25 run data get storage arenaproject:game_memory ring.s
execute store result storage arenaproject:game_memory ring.sx float 2 run compute default integer arenaproject:match/overtime/ring/size/x
execute store result storage arenaproject:game_memory ring.sz float 2 run compute default integer arenaproject:match/overtime/ring/size/z
execute store result storage arenaproject:game_memory ring.sy float 4 run data get storage arenaproject:game_memory ring.height
execute store result storage arenaproject:game_memory ring.xa float 0.025 run compute default integer arenaproject:match/overtime/ring/text/xa
execute store result storage arenaproject:game_memory ring.xb float 0.025 run compute default integer arenaproject:match/overtime/ring/text/xb
execute store result storage arenaproject:game_memory ring.za float 0.025 run compute default integer arenaproject:match/overtime/ring/text/za
execute store result storage arenaproject:game_memory ring.zb float 0.025 run compute default integer arenaproject:match/overtime/ring/text/zb
function arenaproject:match/overtime/ring/walls with storage arenaproject:game_memory ring
