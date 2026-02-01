extends RigidBody2D

func _ready():
    await get_tree().create_timer(3).timeout
    queue_free()


func _on_body_entered(body: Node) -> void:
    print("hit")
    if body.name == "Character":
        print("hit")
        body.can_control = false
        body.velocity += linear_velocity * 50
        body.can_control_timeout.start()
        queue_free()
