extends Camera2D

@export var random_strength: float = 30.0 
@export var shake_fade: float = 3 

var rng = RandomNumberGenerator.new()

var shake_strength: float = 0.0

signal shake_camera

func _ready():
    shake_camera.connect(apply_shake)

func _process(delta: float) -> void:
    if shake_strength > 0.0:
        shake_strength = lerp(shake_strength, 0.0, shake_fade * delta)

        offset = random_offset()

func apply_shake():
    print("shake")
    shake_strength = random_strength

func random_offset() -> Vector2:
    return Vector2(rng.randf_range(-shake_strength, shake_strength), rng.randf_range(-shake_strength,shake_strength))
