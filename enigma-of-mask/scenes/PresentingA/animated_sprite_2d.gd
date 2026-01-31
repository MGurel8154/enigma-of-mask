extends AnimatedSprite2D


@export var frame_count: int = 0
@export var loop_count: int = 1 # TODO: -1 waits for signal to interrupt
@export var frame_durations: Dictionary[int, float] = {}

var default_duration = 0.2

signal custom_animation_ended
signal on_frame

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
    play_custom_animation()

func play_custom_animation():
    stop()

    for j in range(loop_count):
        for i in sprite_frames.get_frame_count(animation):
            frame = i
            on_frame.emit(i)

            var wait_time = frame_durations.get(i, default_duration)

            await get_tree().create_timer(wait_time).timeout

    stop()

    custom_animation_ended.emit()
