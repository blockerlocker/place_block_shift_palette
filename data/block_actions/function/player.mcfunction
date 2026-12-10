execute if predicate blpack:mined_block run function block_actions:mined_block/main

function iris:get_target

tag @s remove block_actions_replaceable

execute at @n[type=marker,tag=iris.targeted_block] if block ~ ~ ~ #replaceable run tag @s add block_actions_replaceable

tag @s remove block_actions_face_up
tag @s remove block_actions_face_west
tag @s remove block_actions_face_east
tag @s remove block_actions_face_north
tag @s remove block_actions_face_south
tag @s remove block_actions_face_down

execute if data storage iris:output TargetedFace{Direction:UP} run tag @s add block_actions_face_up
execute if data storage iris:output TargetedFace{Direction:WEST} run tag @s add block_actions_face_west
execute if data storage iris:output TargetedFace{Direction:EAST} run tag @s add block_actions_face_east
execute if data storage iris:output TargetedFace{Direction:NORTH} run tag @s add block_actions_face_north
execute if data storage iris:output TargetedFace{Direction:SOUTH} run tag @s add block_actions_face_south
execute if data storage iris:output TargetedFace{Direction:DOWN} run tag @s add block_actions_face_down

execute store result score @s block_actions_x run data get entity @n[type=marker,tag=iris.targeted_block] Pos[0]
execute store result score @s block_actions_y run data get entity @n[type=marker,tag=iris.targeted_block] Pos[1]
execute store result score @s block_actions_z run data get entity @n[type=marker,tag=iris.targeted_block] Pos[2]
