# Open Donations Dialog
execute as @a[scores={donation=1..}] run dialog show @s elmc:donation
scoreboard players reset @a donation
scoreboard players enable @a donation

# Open Milestones Dialog
execute as @a[scores={milestones=1}] run dialog show @s elmc:milestones

# Load Milestone when a dialog button is clicked (score = 2..24)
execute as @a[scores={milestones=2..24}] run function elmc:milestones/load_selected

# Reset back to 0 so plain /trigger milestones always lands on 1
scoreboard players set @a[scores={milestones=1..}] milestones 0
scoreboard players enable @a milestones

# Add / Subtract Donations (in cents)
execute as @a[scores={dono_add=1..}] run function elmc:donos/dono_add
scoreboard players enable @a dono_add

execute as @a[scores={dono_remove=1..}] run scoreboard players operation #total_cents total -= @s dono_remove
execute if entity @a[scores={dono_remove=1..}] run function elmc:donos/update_display
scoreboard players reset @a dono_remove
scoreboard players enable @a dono_remove

# Hide / Show Board
execute as @a[scores={hide_board=1..}] run team empty extralife
scoreboard players reset @a hide_board
scoreboard players enable @a hide_board

execute as @a[scores={show_board=1..}] run team join extralife WildWest_Dan
scoreboard players reset @a show_board
scoreboard players enable @a show_board
