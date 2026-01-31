extends Node2D

func _ready():
    $AnimatedSprite2D.custom_animation_ended.connect(_animation_ended)

func _animation_ended():
    SceneManager.goto_scene(StateMachine.next_scene_name())
