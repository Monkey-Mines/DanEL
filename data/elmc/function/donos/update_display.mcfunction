scoreboard players operation #dollars elmc_const = #total_cents total
scoreboard players operation #cents elmc_const = #total_cents total
scoreboard players operation #dollars elmc_const /= #100 elmc_const
scoreboard players operation #cents elmc_const %= #100 elmc_const

execute store result storage elmc:dono dollars int 1 run scoreboard players get #dollars elmc_const
execute store result storage elmc:dono cents int 1 run scoreboard players get #cents elmc_const

data modify storage elmc:dono pad set value ""
execute if score #cents elmc_const matches 0..9 run data modify storage elmc:dono pad set value "0"

function elmc:donos/render_display with storage elmc:dono