extends Node

var main_menu: PackedScene = preload("res://scenes/UI/MainMenu.tscn")
var presenting_a: PackedScene = preload("res://scenes/PresentingA/PresentingA.tscn")
var presenting_b: PackedScene = preload("res://scenes/PresentingB/PresentingB.tscn")
var node_2d: PackedScene = preload("res://scenes/node_2d.tscn")

var scene_dictionary = {
    "main_menu": "res://scenes/UI/MainMenu.tscn", 
    "presenting_a": "res://scenes/PresentingA/PresentingA.tscn", 
    "presenting_b": "res://scenes/PresentingB/PresentingB.tscn", 
    "node_2d": "res://scenes/node_2d.tscn", 
}

var active_scene = null

func _ready():
    active_scene = get_tree().root.get_child(-1)
    goto_scene("main_menu")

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
