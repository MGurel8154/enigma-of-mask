extends PathFollow2D

@export var speed: float
var direction = 1

func _process(delta):
    progress += speed * delta * direction
    
    if progress_ratio >= 1.0:
        direction = -1
    elif progress_ratio <= 0.0:
        direction = 1



func _on_killable_body_entered(body: Node2D) -> void:
    print("killablebody")
    if body.name == "Character":
        body.death()

func _on_deathable_body_entered(body: Node2D) -> void:
    print("deathablebody")
    if body.name == "Character":
        body.bounce()
        queue_free()
