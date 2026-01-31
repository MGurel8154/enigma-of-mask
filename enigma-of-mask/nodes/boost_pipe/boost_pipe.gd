extends Node


func _on_boost_area_body_entered(body: Node2D) -> void:
    if body.name == "Character":
      body.boost()

