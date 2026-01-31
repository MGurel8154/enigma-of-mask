extends Node2D

@onready var character_camera: Camera2D = get_node("Character/Camera2D")

@export var camera_focus_time = 2
@export var first_phase_time = 5

var on_phase_2 = false

func _ready():
    StateMachine.on_mask_changed.connect(_on_character_mask_changed)
    var hold_zoom = Vector2(character_camera.zoom.x, character_camera.zoom.y)
    character_camera.zoom = Vector2.ONE
    character_camera.top_level = true
    character_camera.global_position = get_viewport_rect().size/2
    await get_tree().create_timer(camera_focus_time).timeout
    character_camera.zoom = hold_zoom
    character_camera.top_level = false
    character_camera.global_position = $Character.global_position

    await get_tree().create_timer(first_phase_time).timeout
    get_phase2()
    
func get_phase2():
    on_phase_2 = true
    character_camera.random_strength = 5
    character_camera.shake_camera.emit(true)
    $MusicPlayer.pitch_scale = 0.5
    $BooPlayer.play()
    character_camera.zoom = Vector2.ONE * 4
    character_camera.position.y -= 100
    $AnimatedSprite2D.hide()
    $AnimatedSprite2D2.show()
    $MaskLabel.show()
    $MaskLabel2.show()
    $Character.change_to_mask($Character.masks.GAS_MASK)

func _on_character_mask_changed(current_mask):
    if current_mask == "mask_down" and on_phase_2:
        SceneManager.goto_scene(StateMachine.next_scene_name()) 
