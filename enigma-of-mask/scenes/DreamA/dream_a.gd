extends Node2D

@onready var character_camera: Camera2D = get_node("Character/Camera2D")
@onready var audio_stream_player: AudioStreamPlayer = get_node("MusicPlayer")
@onready var boo_stream_player: AudioStreamPlayer = get_node("BooPlayer")

@export var camera_focus_time = 2
@export var first_phase_time = 5

func _ready():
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
    character_camera.shake_camera.emit(true)
    audio_stream_player.pitch_scale = 0.5
    boo_stream_player.play()
