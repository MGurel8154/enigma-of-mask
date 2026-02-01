extends Node2D

func _ready():
    $AnimatedSprite2D.custom_animation_ended.connect(_animation_ended)
    $CanvasLayer2/AnimationPlayer.play("fade_in")

func _animation_ended():
    SceneManager.goto_scene("MainMenu")
