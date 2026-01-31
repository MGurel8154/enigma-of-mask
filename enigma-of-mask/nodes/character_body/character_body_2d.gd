extends CharacterBody2D

const SPEED = 200.0
const JUMP_VELOCITY = -400.0
const BOOST_VELOCITY = -800.0
var can_control:= true

@onready var camera: Camera2D = get_node("Camera2D")
@onready var animated_sprite: AnimatedSprite2D = get_node("AnimatedSprite2D")

enum masks { GAS_MASK, BLACK_MASK, NO_MASK }
var current_mask: masks = masks.NO_MASK

var mask_names = {
    masks.GAS_MASK: "gas_mask",
    masks.BLACK_MASK: "black_mask",
    masks.NO_MASK: "mask_down",
}

signal mask_changed(current_mask)

func _physics_process(delta: float) -> void:
    if velocity.y > 0:
        animated_sprite.play(mask_names[current_mask] + "_hover_down")
    if velocity.y < 0:
        animated_sprite.play(mask_names[current_mask] + "_hover_up")

    # Add the gravity.
    if not is_on_floor():
        velocity += get_gravity() * delta



    # Handle jump.
    if Input.is_action_just_pressed("jump") and is_on_floor():
        velocity.y = JUMP_VELOCITY

    # Get the input direction and handle the movement/deceleration.
    # As good practice, you should replace UI actions with custom gameplay actions.
    var direction := Input.get_axis("ui_left", "ui_right")
    if direction:
        if can_control:
            velocity.x = direction * SPEED

        if is_on_floor():
            animated_sprite.play(mask_names[current_mask] + "_run")
        if velocity.x < 0:
            animated_sprite.flip_h = true
        if velocity.x > 0:
            animated_sprite.flip_h = false
    else:
        if can_control:
            velocity.x = move_toward(velocity.x, 0, SPEED)
        else: 
            velocity.x = move_toward(velocity.x, 0, 2)

        if is_on_floor():
            animated_sprite.play(mask_names[current_mask] + "_idle")

    move_and_slide()

func _input(event: InputEvent) -> void:
    if event.is_action_pressed("gas_mask"):
        change_to_mask(masks.GAS_MASK)
    if event.is_action_pressed("black_mask"):
        change_to_mask(masks.BLACK_MASK)
    if event.is_action_pressed("no_mask"):
        change_to_mask(masks.NO_MASK)


func change_to_mask(mask: masks):
    if mask == masks.NO_MASK:
        $MaskeLabel.text = "Maskesiz"
    if mask == masks.GAS_MASK:
        $MaskeLabel.text = "Gaz maskesi"
    if mask == masks.BLACK_MASK:
        $MaskeLabel.text = "Siyah maske"
    current_mask = mask

    mask_changed.emit(current_mask)

func bounce():
    velocity.y = JUMP_VELOCITY

func death():
    print("dead")
    SceneManager.goto_scene("test")

func boost(force):
    camera.shake_camera.emit()
    velocity = force
