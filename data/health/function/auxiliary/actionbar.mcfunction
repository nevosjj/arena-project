# Durante la pausa tra i round l'actionbar mostra il vincitore (match:events/round_pause)
execute if stopwatch match:round_break 0.. run return fail

title @s actionbar \
    [{"atlas":"minecraft:particles","bold":false,"italic":false,"sprite":"heart"}," ",\
    {"color":"dark_green","score":{"name":"@s","objective":"stat.current_health"},"shadow_color":-11184811},\
    {"color":"dark_gray","text":" ("},\
    {"color":"#c47777","score":{"name":"@s","objective":"recent_damage"},"shadow_color":-11184811},\
    {"color":"dark_gray","text":")"} \
    ," ",{"text":"|| ","color":"dark_gray","bold":true},\
    {"text":"UTIL ","color":"green","bold":true},\
    {"color":"gray","score":{"name":"@s","objective":"cooldown.utility_timer"},"shadow_color":-11184811}," ",\
    {"text":"SUPP ","color":"green","bold":true},\
    {"color":"gray","score":{"name":"@s","objective":"cooldown.support_timer"},"shadow_color":-11184811}," ",\
    {"text":"ULT ","color":"gold","bold":true},\
    {"color":"gray","score":{"name":"@s","objective":"cooldown.ultimate_timer"},"shadow_color":-11184811}]