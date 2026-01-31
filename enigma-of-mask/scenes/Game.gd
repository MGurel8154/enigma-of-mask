extends Node

var main_menu: PackedScene = preload("res://scenes/UI/MainMenu.tscn")
# var presenting_a: PackedScene = preload("res://scenes/PresentingA/PresentingA.tscn")
var presenting_a: PackedScene = preload("res://scenes/node_2d.tscn")
var presenting_b: PackedScene = preload("res://scenes/PresentingB/PresentingB.tscn")

var active_scene: Node2D


func _ready():
  active_scene = main_menu.instantiate()
  add_child(active_scene)

func ChangeToScene(to_scene: PackedScene):
  active_scene.queue_free()
  active_scene = to_scene.instantiate()
  add_child(active_scene)

func _input(event: InputEvent) -> void:
  if event is InputEventKey and event.pressed:
    if event.keycode == KEY_A:
      ChangeToScene(presenting_a)
    if event.keycode == KEY_B:
      ChangeToScene(presenting_b)
