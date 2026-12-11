execute summon item_display run function place_block_shift_palette:zzz/get_blockstate

data modify storage place_block_shift_palette:temp all.block_id set from storage place_block_shift_palette:temp all.blockstate.id

data modify entity @s data.block_id set from storage place_block_shift_palette:temp all.block_id

execute if data storage place_block_shift_palette:temp all{block_id:"minecraft:air"} run return run kill @s

data merge storage place_block_shift_palette:temp {all:{"0state":"","0sep":"","1state":"","1sep":"","2state":"","2sep":"","3state":"","3sep":"","4state":"","4sep":"","5state":"","5sep":"","6state":""}}
execute if data storage place_block_shift_palette:temp all.setblock_properties[0] run data modify storage place_block_shift_palette:temp all.0state set from storage place_block_shift_palette:temp all.setblock_properties[0].raw
execute if data storage place_block_shift_palette:temp all.setblock_properties[1] run data modify storage place_block_shift_palette:temp all.1state set from storage place_block_shift_palette:temp all.setblock_properties[1].raw
execute if data storage place_block_shift_palette:temp all.setblock_properties[1] run data modify storage place_block_shift_palette:temp all.0sep set value ","
execute if data storage place_block_shift_palette:temp all.setblock_properties[2] run data modify storage place_block_shift_palette:temp all.2state set from storage place_block_shift_palette:temp all.setblock_properties[2].raw
execute if data storage place_block_shift_palette:temp all.setblock_properties[2] run data modify storage place_block_shift_palette:temp all.1sep set value ","
execute if data storage place_block_shift_palette:temp all.setblock_properties[3] run data modify storage place_block_shift_palette:temp all.3state set from storage place_block_shift_palette:temp all.setblock_properties[3].raw
execute if data storage place_block_shift_palette:temp all.setblock_properties[3] run data modify storage place_block_shift_palette:temp all.2sep set value ","
execute if data storage place_block_shift_palette:temp all.setblock_properties[4] run data modify storage place_block_shift_palette:temp all.4state set from storage place_block_shift_palette:temp all.setblock_properties[4].raw
execute if data storage place_block_shift_palette:temp all.setblock_properties[4] run data modify storage place_block_shift_palette:temp all.3sep set value ","
execute if data storage place_block_shift_palette:temp all.setblock_properties[5] run data modify storage place_block_shift_palette:temp all.5state set from storage place_block_shift_palette:temp all.setblock_properties[5].raw
execute if data storage place_block_shift_palette:temp all.setblock_properties[5] run data modify storage place_block_shift_palette:temp all.4sep set value ","
execute if data storage place_block_shift_palette:temp all.setblock_properties[6] run data modify storage place_block_shift_palette:temp all.6state set from storage place_block_shift_palette:temp all.setblock_properties[6].raw
execute if data storage place_block_shift_palette:temp all.setblock_properties[6] run data modify storage place_block_shift_palette:temp all.5sep set value ","

function place_block_shift_palette:zzz/get_setblock_properties with storage place_block_shift_palette:temp all

execute if block ~ ~ ~ #stairs run data modify entity @s data.stairs set from storage place_block_shift_palette:temp all.properties
execute if block ~ ~ ~ #slabs run data modify entity @s data.slabs set from storage place_block_shift_palette:temp all.properties
execute if block ~ ~ ~ #doors run data modify entity @s data.doors set from storage place_block_shift_palette:temp all.properties
execute if block ~ ~ ~ #trapdoors run data modify entity @s data.trapdoors set from storage place_block_shift_palette:temp all.properties
execute if block ~ ~ ~ #fences run data modify entity @s data.fences set from storage place_block_shift_palette:temp all.properties
execute if block ~ ~ ~ #fence_gates run data modify entity @s data.fence_gates set from storage place_block_shift_palette:temp all.properties
execute if block ~ ~ ~ #walls run data modify entity @s data.walls set from storage place_block_shift_palette:temp all.properties
execute if block ~ ~ ~ #standing_signs run data modify entity @s data.standing_signs set from storage place_block_shift_palette:temp all.properties
execute if block ~ ~ ~ #wall_signs run data modify entity @s data.wall_signs set from storage place_block_shift_palette:temp all.properties
execute if block ~ ~ ~ #ceiling_hanging_signs run data modify entity @s data.ceiling_hanging_signs set from storage place_block_shift_palette:temp all.properties
execute if block ~ ~ ~ #wall_hanging_signs run data modify entity @s data.wall_hanging_signs set from storage place_block_shift_palette:temp all.properties
execute if block ~ ~ ~ #buttons run data modify entity @s data.buttons set from storage place_block_shift_palette:temp all.properties
execute if block ~ ~ ~ #pressure_plates run data modify entity @s data.pressure_plates set from storage place_block_shift_palette:temp all.properties
execute if block ~ ~ ~ #logs run data modify entity @s data.logs set from storage place_block_shift_palette:temp all.properties
execute if block ~ ~ ~ #beds run data modify entity @s data.beds set from storage place_block_shift_palette:temp all.properties
execute if block ~ ~ ~ #candles run data modify entity @s data.candles set from storage place_block_shift_palette:temp all.properties