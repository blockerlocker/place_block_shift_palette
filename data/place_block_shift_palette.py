import os, sys, urllib.request, json
from pathlib import Path

os.chdir(Path(__file__).resolve().parent.parent)
sys.path.append(str(Path.cwd()))


### Debug ###
CACHE = True


if not Path(Path(__file__).resolve().parent).name == "data":
    print(f"!-This module must be stored within the 'data' folder of your pack to generate correctly!")
    input("Press Enter to exit program...")
    sys.exit()

if not Path("blpack.py").is_file():
    with open("blpack.py", "w", encoding="utf-8") as blpack_main:
        blpack_main.write(urllib.request.urlopen("https://raw.githubusercontent.com/blockerlocker/blpack/main/blpack.py").read().decode('utf-8'))

import blpack

MCVERSION = blpack.import_config_version()
TEMPDIR = "blockerlocker_temp"

blpack.remove_paths([
    "data/place_block_shift_palette/function/zzz/replace"
])

blpack.datagen_reports(MCVERSION,TEMPDIR)

with open(f"{TEMPDIR}/generated/reports/blocks.json","r") as blocks_json:
    blockstates = json.load(blocks_json)

def replace_function(block_id,function_name):
    function = []
    for state in blockstates[block_id]["states"]:
        properties = "["
        for property in state["properties"]:
            properties += f"{property}={state["properties"][property]},"
        properties = properties[:-1]
        properties += "]"
        function.append(f"$fill $(x1) $(y1) $(z1) $(x2) $(y2) $(z2) $(fill){properties} replace $(replace){properties} strict")

    blpack.string_to_file("\n".join(function),"data/place_block_shift_palette/function/zzz/replace",f"{function_name}.mcfunction")

replace_function("minecraft:acacia_stairs","stair")
replace_function("minecraft:acacia_slab","slab")
replace_function("minecraft:acacia_fence","fence")
replace_function("minecraft:acacia_fence_gate","fence_gate")
replace_function("minecraft:acacia_door","door")
replace_function("minecraft:acacia_trapdoor","trapdoor")
replace_function("minecraft:acacia_button","button")
replace_function("minecraft:acacia_pressure_plate","pressure_plate")
replace_function("minecraft:acacia_sign","sign")
replace_function("minecraft:acacia_hanging_sign","hanging_sign")
replace_function("minecraft:acacia_log","pillar")
replace_function("minecraft:andesite_wall","wall")


if CACHE != True: blpack.remove_paths(TEMPDIR)