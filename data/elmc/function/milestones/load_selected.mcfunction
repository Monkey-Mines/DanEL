execute store result score #m_len elmc_const run data get storage elmc:milestones list
scoreboard players operation #m_idx elmc_const = @s milestones
scoreboard players remove #m_idx elmc_const 2


scoreboard players reset .Line1 total
scoreboard players reset .Line2 total
scoreboard players reset .Line3 total

# Slot 1 + Campaign/Stretch Goal
execute if score #m_idx elmc_const < #m_len elmc_const store result storage elmc:milestones args.idx int 1 run scoreboard players get #m_idx elmc_const
execute if score #m_idx elmc_const < #m_len elmc_const run data modify storage elmc:milestones args.slot set value ".Line1"
execute if score #m_idx elmc_const < #m_len elmc_const run scoreboard players set .Line1 total 70
execute if score #m_idx elmc_const < #m_len elmc_const run function elmc:milestones/fetch_entry with storage elmc:milestones args
execute if score #m_idx elmc_const < #m_len elmc_const run function elmc:milestones/apply_goal with storage elmc:milestones current

# Slot 2
scoreboard players add #m_idx elmc_const 1
execute if score #m_idx elmc_const < #m_len elmc_const store result storage elmc:milestones args.idx int 1 run scoreboard players get #m_idx elmc_const
execute if score #m_idx elmc_const < #m_len elmc_const run data modify storage elmc:milestones args.slot set value ".Line2"
execute if score #m_idx elmc_const < #m_len elmc_const run scoreboard players set .Line2 total 60
execute if score #m_idx elmc_const < #m_len elmc_const run function elmc:milestones/fetch_entry with storage elmc:milestones args

# Slot 3
scoreboard players add #m_idx elmc_const 1
execute if score #m_idx elmc_const < #m_len elmc_const store result storage elmc:milestones args.idx int 1 run scoreboard players get #m_idx elmc_const
execute if score #m_idx elmc_const < #m_len elmc_const run data modify storage elmc:milestones args.slot set value ".Line3"
execute if score #m_idx elmc_const < #m_len elmc_const run scoreboard players set .Line3 total 50
execute if score #m_idx elmc_const < #m_len elmc_const run function elmc:milestones/fetch_entry with storage elmc:milestones args