$tag @e[type=marker,tag=place_block_shift_palette,nbt={data:{block_id:"$(block_a)"}}] add place_block_shift_palette_block_a
$tag @e[type=marker,tag=place_block_shift_palette,nbt={data:{block_id:"$(block_b)"}}] add place_block_shift_palette_block_b

$execute as @e[type=marker,tag=place_block_shift_palette_block_a] run data modify entity @s data.block_id set value "$(block_b)"
$execute as @e[type=marker,tag=place_block_shift_palette_block_b] run data modify entity @s data.block_id set value "$(block_a)"

tag @e[type=marker,tag=place_block_shift_palette_block_a] add place_block_shift_palette_refresh
tag @e[type=marker,tag=place_block_shift_palette_block_b] add place_block_shift_palette_refresh

execute as @e[type=marker,tag=place_block_shift_palette_refresh] at @s run function place_block_shift_palette:zzz/refresh_block with entity @s data

tag @e[type=marker,tag=place_block_shift_palette_block_a] remove place_block_shift_palette_block_a
tag @e[type=marker,tag=place_block_shift_palette_block_b] remove place_block_shift_palette_block_b
tag @e[type=marker,tag=place_block_shift_palette_refresh] remove place_block_shift_palette_refresh