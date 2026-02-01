extends Node

var game_flow = [
    "MainMenu",
    "PresentingA",
    "BedroomA",
    "DreamA",
    "DreamALevel1",
    "DreamALevel2",
]
var current_flow_index = 0

signal on_mask_changed(current_mask)

func next_scene_name() -> String:
    if current_flow_index <= len(game_flow):
        current_flow_index+=1
        return game_flow[current_flow_index-1]
    return game_flow[0]
