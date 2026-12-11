$execute unless entity @e[type=marker,tag=place_block_shift_palette,nbt=!{data:{block_id:"$(block_id)"}}] run return fail

data modify storage place_block_shift_palette:temp all.block_a set from entity @s data.block_id
$data modify storage place_block_shift_palette:temp all.block_b set from entity @e[type=marker,tag=place_block_shift_palette,nbt=!{data:{block_id:"$(block_id)"}},limit=1,sort=random] data.block_id

function place_block_shift_palette:zzz/swap_palette with storage place_block_shift_palette:temp all