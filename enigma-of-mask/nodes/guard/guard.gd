extends Node2D

var projectile = preload("res://nodes/guard/projectile.tscn")

@export var projectile_lifetime: int = 3
@export var force: Vector2 = Vector2(1000, -100) 

func Throw():
    var new: RigidBody2D = projectile.instantiate()
    add_child(new)
    new.apply_impulse(force)

    await get_tree().create_timer(projectile_lifetime).timeout
    new.queue_free()

func _on_throw_timer_timeout() -> void:
    Throw()
