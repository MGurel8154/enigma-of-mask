extends Node2D

func _ready():
    $AnimationPlayer.play("cycle")

func _on_area_2d_body_entered(body: Node2D) -> void:
    if body.name == "Character":
        body.death()
