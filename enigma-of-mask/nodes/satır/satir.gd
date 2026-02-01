extends Node2D

@export var speed = 1.0

func _ready():
    $AnimationPlayer.play("cycle")
    $AnimationPlayer.speed_scale = speed

func _on_area_2d_body_entered(body: Node2D) -> void:
    if body.name == "Character":
        body.death()
