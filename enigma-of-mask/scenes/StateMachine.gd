extends Node

var game_flow = [
    "main_menu",
    "presenting_a",
    "bedroom_a",
    "dream_a",
    "dream_a_level_1",
    "presenting_b",
    "bedroom_b",
    "dream_b",
]
var current_flow_index = 0

signal on_mask_changed(current_mask)

func next_scene_name() -> String:
    if current_flow_index <= len(game_flow):
        current_flow_index+=1
        return game_flow[current_flow_index-1]
    return game_flow[0]
