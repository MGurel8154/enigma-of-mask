extends Node

@export var force: Vector2 = Vector2(0, -600)

@onready var particles: GPUParticles2D = get_node("GPUParticles2D")

enum { GAS, AIR }
var booster_state = GAS

func _ready() -> void:
    StateMachine.on_mask_changed.connect(_on_mask_changed)

func _on_boost_area_body_entered(body: Node2D) -> void:
    print("helo")
    if body.name == "Character" and booster_state == AIR:
      body.boost(force)

func _on_mask_changed(current_mask):
    var material: ParticleProcessMaterial = particles.process_material
    if current_mask == "gas_mask":
        material.color = Color(0, 1, 0)
        booster_state = GAS
    else:
        material.color = Color(1, 1, 1)
        booster_state = AIR
