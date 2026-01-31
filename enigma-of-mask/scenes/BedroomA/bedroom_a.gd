extends Node2D

@onready var door_sound = get_node("DoorSound")

func _ready():
    $AnimatedSprite2D.custom_animation_ended.connect(_animation_ended)
    $AnimatedSprite2D.on_frame.connect(_on_frame)

func _animation_ended():
    SceneManager.goto_scene(StateMachine.next_scene_name())

func _on_frame(frame):
    if frame == 1:
        door_sound.play()
    if frame == 3:
        $CanvasLayer2/AnimationPlayer.play("fade_out")
