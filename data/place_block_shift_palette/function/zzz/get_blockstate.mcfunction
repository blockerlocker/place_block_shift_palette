loot replace entity @s contents loot blockstate:get

data modify storage place_block_shift_palette:temp all.blockstate set from entity @s item.components."minecraft:custom_data"

data modify storage place_block_shift_palette:temp all.setblock_properties set from entity @s item.components."minecraft:writable_book_content".pages

kill @s