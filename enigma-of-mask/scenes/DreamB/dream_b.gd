extends Node2D

@onready var character_camera: Camera2D = get_node("Character/Camera2D")

var on_phase_2 = false

func _ready():
    $CanvasLayer2/AnimationPlayer.play("fade_in")
    Music.stop()

    character_camera.random_strength = 5
    character_camera.shake_camera.emit(true)

    await get_tree().create_timer(12).timeout
    on_phase_2 = true

    $QuitLabel.show()

func _input(event: InputEvent) -> void:
    if event.is_action_pressed("quit") and on_phase_2:
        SceneManager.goto_scene("BedroomA_2")
