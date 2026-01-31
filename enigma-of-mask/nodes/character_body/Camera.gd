extends Camera2D

@export var random_strength: float = 30.0 
@export var shake_fade: float = 3 

var rng = RandomNumberGenerator.new()

var shake_strength: float = 0.0
var do_fade = true

signal shake_camera(no_fade)

func _ready():
    shake_camera.connect(apply_shake)

func _process(delta: float) -> void:
    if shake_strength > 0.0:
        if do_fade:
            shake_strength = lerp(shake_strength, 0.0, shake_fade * delta)

        offset = random_offset()

func apply_shake(no_fade):
    print("shake")
    shake_strength = random_strength
    do_fade = not no_fade

func random_offset() -> Vector2:
    return Vector2(rng.randf_range(-shake_strength, shake_strength), rng.randf_range(-shake_strength,shake_strength))
