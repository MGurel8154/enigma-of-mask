extends Node

var scene_dictionary = {
    "main_menu": "res://scenes/UI/MainMenu/MainMenu.tscn", 
    "presenting_a": "res://scenes/PresentingA/PresentingA.tscn", 
    "bedroom_a": "res://scenes/BedroomA/BedroomA.tscn",
    "dream_a": "res://scenes/DreamA/DreamA.tscn",
    "test": "res://scenes/node_2d.tscn", 
    "dream_a_level_1": "res://scenes/DreamALevel/DreamALevel1.tscn",
}

var active_scene = null

func _ready():
    active_scene = get_tree().root.get_child(-1)
    if active_scene.name == "Game":
        goto_scene(StateMachine.next_scene_name())

func goto_scene(name):
    var path = scene_dictionary[name]
    if path == null:
        return
    _deferred_goto_scene.call_deferred(path)

func _deferred_goto_scene(path):
    active_scene.free()
    var s = ResourceLoader.load(path)
    active_scene = s.instantiate()
    get_tree().root.add_child(active_scene)
    get_tree().current_scene = active_scene
