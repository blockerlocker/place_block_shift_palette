execute unless entity @n[type=marker,distance=..0.1,tag=place_block_shift_palette] run summon marker ~ ~ ~ {Tags:[place_block_shift_palette]}
execute if block ~ ~ ~ #doors positioned ~ ~1 ~ unless entity @n[type=marker,distance=..0.1,tag=place_block_shift_palette] run summon marker ~ ~ ~ {Tags:[place_block_shift_palette]}
execute if block ~ ~ ~ #beds positioned ~1 ~ ~ unless entity @n[type=marker,distance=..0.1,tag=place_block_shift_palette] run summon marker ~ ~ ~ {Tags:[place_block_shift_palette]}
execute if block ~ ~ ~ #beds positioned ~-1 ~ ~ unless entity @n[type=marker,distance=..0.1,tag=place_block_shift_palette] run summon marker ~ ~ ~ {Tags:[place_block_shift_palette]}
execute if block ~ ~ ~ #beds positioned ~ ~ ~1 unless entity @n[type=marker,distance=..0.1,tag=place_block_shift_palette] run summon marker ~ ~ ~ {Tags:[place_block_shift_palette]}
execute if block ~ ~ ~ #beds positioned ~ ~ ~-1 unless entity @n[type=marker,distance=..0.1,tag=place_block_shift_palette] run summon marker ~ ~ ~ {Tags:[place_block_shift_palette]}

execute as @e[type=marker,tag=place_block_shift_palette] at @s run function place_block_shift_palette:zzz/store_blockstate

execute as @n[type=marker,distance=..0.1,tag=place_block_shift_palette] run function place_block_shift_palette:zzz/find_block_to_swap with entity @s data

data remove storage place_block_shift_palette:temp all