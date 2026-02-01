extends Node

var scene_dictionary = {
    "MainMenu": "res://scenes/UI/MainMenu/MainMenu.tscn", 
    "PresentingA": "res://scenes/PresentingA/PresentingA.tscn", 
    "BedroomA": "res://scenes/BedroomA/BedroomA.tscn",
    "BedroomA_2": "res://scenes/BedroomA/BedroomA_2.tscn",
    "DreamA": "res://scenes/DreamA/DreamA.tscn",
    "DreamALevel1": "res://scenes/DreamALevel/DreamALevel1.tscn",
    "DreamALevel2": "res://scenes/DreamALevel/DreamALevel2.tscn",
    "DreamALevel3": "res://scenes/DreamALevel/DreamALevel3.tscn",
    "DreamALevel4": "res://scenes/DreamALevel/DreamALevel4.tscn",
    "DreamB": "res://scenes/DreamB/DreamB.tscn",
    "Node2D": "res://scenes/node_2d.tscn", 
}

var active_scene = null

func _ready():
    active_scene = get_tree().root.get_child(-1)
    if active_scene.name == "Game":
        goto_scene("MainMenu")
    else:
        StateMachine.current_flow_index = StateMachine.game_flow.find(name)


func goto_scene(name):
    var path = scene_dictionary[name]
    if path == null:
        return
    _deferred_goto_scene.call_deferred(path)
    StateMachine.current_flow_index = StateMachine.game_flow.find(name)

func _deferred_goto_scene(path):
    active_scene.free()
    var s = ResourceLoader.load(path)
    active_scene = s.instantiate()
    get_tree().root.add_child(active_scene)
    get_tree().current_scene = active_scene
