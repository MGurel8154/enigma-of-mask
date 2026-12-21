extends Node2D

const ENTERANCE_SPEED = 100.0
const PHASE_1_SPEED = 40.0

var character = null
var in_enterance = false
var in_phase_1 = false

func _ready() -> void:
    StateMachine.on_mask_changed.connect(_on_mask_changed)

# Speed always follows from where the character is and which mask is on,
# so it stays right when the mask changes inside the crowd.
func update_speed():
    if character == null:
        return

    if character.current_mask == character.masks.BLACK_MASK:
        character.SPEED = character.BASE_SPEED
    elif in_phase_1:
        character.SPEED = PHASE_1_SPEED
    elif in_enterance:
        character.SPEED = ENTERANCE_SPEED
    else:
        character.SPEED = character.BASE_SPEED

    if not in_enterance and not in_phase_1:
        character = null

func _on_mask_changed(_current_mask):
    update_speed()

func _on_enterance_body_entered(body: Node2D) -> void:
    if body.name == "Character":
        character = body
        in_enterance = true
        update_speed()

func _on_enterance_body_exited(body: Node2D) -> void:
    if body.name == "Character":
        character = body
        in_enterance = false
        update_speed()

func _on_phase_1_body_entered(body: Node2D) -> void:
    if body.name == "Character":
        character = body
        in_phase_1 = true
        update_speed()

func _on_phase_1_body_exited(body: Node2D) -> void:
    if body.name == "Character":
        character = body
        in_phase_1 = false
        update_speed()

func _on_phase_2_body_entered(body: Node2D) -> void:
    if body.name == "Character":
        if body.current_mask != body.masks.BLACK_MASK:
            body.velocity.x = -150
            body.lose_control(0.8, true)
