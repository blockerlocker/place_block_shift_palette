advancement revoke @s only block_actions:placed_block

execute unless entity @s[tag=block_actions_replaceable] run function block_actions:placed_block/position_snap

execute store result storage block_actions:temp all.x int 1 run scoreboard players get @s block_actions_x
execute store result storage block_actions:temp all.y int 1 run scoreboard players get @s block_actions_y
execute store result storage block_actions:temp all.z int 1 run scoreboard players get @s block_actions_z

function block_actions:placed_block/commit with storage block_actions:temp all

data remove storage block_actions:temp all