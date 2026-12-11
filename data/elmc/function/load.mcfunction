#Scoreboard Setup
scoreboard objectives add total dummy {"text":"EXTRA LIFE","color":"yellow","bold":true}
scoreboard objectives setdisplay sidebar.team.light_purple total
scoreboard objectives add initialized dummy

#Team Setup
team add extralife "Extra Life"
team modify extralife color light_purple

scoreboard players display numberformat .Line0 total blank
scoreboard players display numberformat .Line1 total blank
scoreboard players display numberformat .Line2 total blank
scoreboard players display numberformat .Line3 total blank
scoreboard players display numberformat .Spacer1 total blank
scoreboard players display numberformat .Spacer2 total blank
scoreboard players display numberformat .Goal total blank

scoreboard players set .Spacer1 total 90
scoreboard players set .Line0 total 80
scoreboard players set .Line1 total 70
scoreboard players set .Line2 total 60
scoreboard players set .Line3 total 50
scoreboard players set .Spacer2 total 20
scoreboard players set .Goal total 10

tellraw @a {"bold":true,"color":"yellow","text":"Dan's Extra Life Datapack Loaded..."}