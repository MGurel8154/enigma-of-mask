extends RigidBody2D

# Strong enough to throw the character over the gaps next to the guards
@export var knockback: Vector2 = Vector2(600, -200)

var direction = 1.0 # set by the guard, 1 right, -1 left

func _ready():
    await get_tree().create_timer(3).timeout
    queue_free()


func _on_body_entered(body: Node) -> void:
    print("hit")
    if body.name == "Character":
        print("hit")
        # linear_velocity is already the bounced one here, so don't use it
        body.velocity = Vector2(knockback.x * direction, knockback.y)
        body.lose_control(0.5)
        queue_free()
