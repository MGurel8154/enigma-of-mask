extends Node

@export var force: Vector2 = Vector2(0, -600)

func _on_boost_area_body_entered(body: Node2D) -> void:
    print("helo")
    if body.name == "Character":
      body.boost(force)
