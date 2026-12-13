say Initializing...
team join extralife WildWest_Dan

scoreboard players display numberformat current total blank
scoreboard players display numberformat .Line0 total blank
scoreboard players display numberformat .Line1 total blank
scoreboard players display numberformat .Line2 total blank
scoreboard players display numberformat .Line3 total blank
scoreboard players display numberformat .Spacer1 total blank
scoreboard players display numberformat .Spacer2 total blank
scoreboard players display numberformat .Goal total blank

scoreboard players set current total 100
scoreboard players set .Spacer1 total 90
scoreboard players set .Line0 total 80
scoreboard players set .Line1 total 70
scoreboard players set .Line2 total 60
scoreboard players set .Line3 total 50
scoreboard players set .Spacer2 total 20
scoreboard players set .Goal total 10
scoreboard players set #total_cents total 0

scoreboard players display name .Spacer1 total {"text":"-----------------------","color":"gray"}
scoreboard players display name .Line0 total {"text":"EXTRA LIFE MILESTONES","bold":true,"color":"gold"}
scoreboard players display name .Spacer2 total {"text":"-----------------------","color":"gray"}

function elmc:donos/update_display
trigger milestones set 2

scoreboard players set initialized initialized 1