extends Area2D

func _on_body_entered(body: Node2D) -> void:
    if body.name == "Character":
        print("sg entered")
        if body.current_mask != body.masks.BLACK_MASK:
            body.can_control = false        
            body.velocity.x = -400
            await get_tree().create_timer(1.0).timeout
            body.can_control = true
