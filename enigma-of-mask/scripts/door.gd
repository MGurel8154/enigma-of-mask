extends StaticBody2D

var player_in_range = false
var is_open = false

@onready var sprite = $MeshInstance2D
@onready var label = $Label

func _ready():
    label.visible = false

func _on_area_2d_body_entered(body: Node2D) -> void:
    print("door range entered")
    if body.name == "Character":
        player_in_range = true
        label.visible = true

func _on_area_2d_body_exited(body: Node2D) -> void:
    print("door range exited")
    if body.name == "Character":
        player_in_range = false
        label.visible = false

func _input(event):
    if player_in_range and event.is_action_pressed("interact"):
        print("keypressed")
        toggle_door()

func toggle_door():
    is_open = !is_open
    
    if is_open:
        sprite.modulate.a = 0.3
        print("Kapı açıldı, artık geçebilirsin.")
    else:
        sprite.modulate.a = 1.0
        print("Kapı kapandı, artık duvarsın.")
