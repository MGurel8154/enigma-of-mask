extends Node2D

var projectile = preload("res://nodes/guard/projectile.tscn")

@export var force: Vector2 = Vector2(1000, -100) 

var do_shoot = true

func _ready() -> void:
    StateMachine.on_mask_changed.connect(_on_mask_changed)

func Throw():
    if not do_shoot:
        return

    var new: RigidBody2D = projectile.instantiate()
    new.direction = signf(force.x)
    add_child(new)
    new.apply_impulse(force)


func _on_throw_timer_timeout() -> void:
    Throw()

func _on_mask_changed(current_mask):
    if current_mask == "black_mask":
        do_shoot = false    
    else:
        do_shoot = true
