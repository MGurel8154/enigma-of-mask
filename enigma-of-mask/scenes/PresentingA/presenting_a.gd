extends Node2D

@onready var knife_sound: AudioStreamPlayer = get_node("KnifeSound")

func _ready():
    $AnimatedSprite2D.custom_animation_ended.connect(_animation_ended)
    $AnimatedSprite2D.on_frame.connect(_on_frame)
    $CanvasLayer2/AnimationPlayer.play("fade_in")

func _animation_ended():
    SceneManager.goto_scene(StateMachine.next_scene_name())

func _on_frame(frame):
    if frame == 1:
        knife_sound.play()
