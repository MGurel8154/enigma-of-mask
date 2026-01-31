extends Node2D

@onready var character_camera: Camera2D = get_node("Character/Camera2D")

func _ready():
    var hold_zoom = Vector2(character_camera.zoom.x, character_camera.zoom.y)
    character_camera.zoom = Vector2.ONE
    character_camera.top_level = true
    character_camera.global_position = get_viewport_rect().size/2
    await get_tree().create_timer(2).timeout
    character_camera.zoom = hold_zoom
    character_camera.top_level = false
    character_camera.global_position = $Character.global_position
