extends Area2D

func _on_body_entered(body: Node2D) -> void:
    if body.name == "Character":
        print("sg entered")
        body.can_control = false        
        body.velocity.x = -400
        await get_tree().create_timer(2.0).timeout
        body.can_control = true
