# Scoreboard Setup
scoreboard objectives add total dummy {"text":"EXTRA LIFE","color":"yellow","bold":true}
scoreboard objectives setdisplay sidebar.team.light_purple total
scoreboard objectives add initialized dummy
scoreboard objectives add elmc_const dummy
scoreboard players set #100 elmc_const 100

# Triggers
scoreboard objectives add donation trigger
scoreboard objectives add dono_add trigger
scoreboard objectives add dono_remove trigger
scoreboard objectives add milestones trigger
scoreboard objectives add hide_board trigger
scoreboard objectives add show_board trigger

# Team Setup
team add extralife "Extra Life"
team modify extralife color light_purple

# Milestone List (includes per-milestone Goal line)
data modify storage elmc:milestones list set value [ \
  {amt: "$620",  desc: " - $25k Lifetime",    goal_label: "Campaign Goal: ", goal_amt: "$4000"}, \
  {amt: "$1500", desc: " - Decked Out II",    goal_label: "Campaign Goal: ", goal_amt: "$4000"}, \
  {amt: "$2500", desc: " - $50 Steam Card",   goal_label: "Campaign Goal: ", goal_amt: "$4000"}, \
  {amt: "$3333", desc: " - Dye My Beard",     goal_label: "Campaign Goal: ", goal_amt: "$4000"}, \
  {amt: "$4000", desc: " - Shave My Head",    goal_label: "Stretch Goal: ",  goal_amt: "$5000"}, \
  {amt: "$4377", desc: " - New High Score!",  goal_label: "Stretch Goal: ",  goal_amt: "$5000"}, \
  {amt: "$5000", desc: " - Extra Life Tattoo",goal_label: "Stretch Goal: ",  goal_amt: "$5000"}, \
  {amt: "$5620", desc: " - $30k Lifetime",    goal_label: "Stretch Goal: ",  goal_amt: "$5620"} \
]

tellraw @a {"bold":true,"color":"yellow","text":"Dan's Extra Life Datapack Loaded..."}