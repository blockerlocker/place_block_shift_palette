function blpack:mined_block/identify
function blpack:mined_block/reset

execute store result storage block_actions:temp all.x int 1 run scoreboard players get @s block_actions_x
execute store result storage block_actions:temp all.y int 1 run scoreboard players get @s block_actions_y
execute store result storage block_actions:temp all.z int 1 run scoreboard players get @s block_actions_z

function block_actions:mined_block/commit with storage block_actions:temp all

data remove storage block_actions:temp all