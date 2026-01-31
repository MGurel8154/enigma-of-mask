extends Node2D
func _on_enterance_body_entered(body: Node2D) -> void:
    if body.name == "Character":
        print("enterance entered")
        if body.current_mask != body.masks.BLACK_MASK:
            body.SPEED = 100

func _on_enterance_body_exited(body: Node2D) -> void:
    if body.name == "Character":
        print("enterance entered")
        if body.current_mask != body.masks.BLACK_MASK:
            body.SPEED = 200

func _on_phase_1_body_entered(body: Node2D) -> void:
    if body.name == "Character":
        print("phase1 entered")
        if body.current_mask != body.masks.BLACK_MASK:
            body.SPEED = 40

func _on_phase_1_body_exited(body: Node2D) -> void:
    if body.name == "Character":
        print("phase1 entered")
        if body.current_mask != body.masks.BLACK_MASK:
            body.SPEED = 200

func _on_phase_2_body_entered(body: Node2D) -> void:
    if body.name == "Character":
        print("phase2 entered")
        if body.current_mask != body.masks.BLACK_MASK:
            body.can_control = false        
            body.velocity.x = -150
            await get_tree().create_timer(0.8).timeout
            body.can_control = true








