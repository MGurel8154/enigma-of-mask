extends CharacterBody2D

const BASE_SPEED = 150.0
var SPEED = BASE_SPEED
const JUMP_VELOCITY = -300.0
const BOOST_VELOCITY = -800.0
var can_control:= true
var pushed_by_crowd = false

@onready var camera: Camera2D = get_node("Camera2D")
@onready var animated_sprite: AnimatedSprite2D = get_node("AnimatedSprite2D")

@onready var can_control_timeout = get_node("CanControlTimeout")

@export var cam_zoom: int = 3

enum masks { GAS_MASK, BLACK_MASK, NO_MASK }
var current_mask: masks = masks.NO_MASK
var mask_timeout = false

var can_jump = false
var jump_assist_timeout = false
const JUMP_ASSIST = 0.2
var timer = 0.0

var mask_names = {
    masks.GAS_MASK: "gas_mask",
    masks.BLACK_MASK: "black_mask",
    masks.NO_MASK: "mask_down",
}

func _ready() -> void:
    change_to_mask(masks.NO_MASK)
    camera.zoom = cam_zoom*Vector2.ONE
    $MaskTimeout.timeout.connect(_on_mask_timeout_ended)
    can_control_timeout.one_shot = true
    can_control_timeout.timeout.connect(_on_can_control_timeout_ended)

signal mask_changed(current_mask)

func _physics_process(delta: float) -> void:
    if velocity.y > 0:
        animated_sprite.play(mask_names[current_mask] + "_hover_down")
    if velocity.y < 0:
        animated_sprite.play(mask_names[current_mask] + "_hover_up")

    # Add the gravity.
    if not is_on_floor():
        velocity += get_gravity() * delta
        timer -= delta
        if timer <= 0:
            can_jump = false
    else:
        can_jump = true
        timer = JUMP_ASSIST


    # Handle jump.
    if Input.is_action_just_pressed("jump") and can_jump:
        velocity.y = JUMP_VELOCITY
        can_jump = false
        timer = 0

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
            velocity.x = move_toward(velocity.x, 0, 10)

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


func change_to_mask(mask: masks, do_timeout: bool = true):
    if mask_timeout and do_timeout:
        return
    
    if mask == masks.NO_MASK:
        $CanvasLayer/Vignette.hide()
    if mask == masks.GAS_MASK:
        $CanvasLayer/Vignette.show()
    if mask == masks.BLACK_MASK:
        $CanvasLayer/Vignette.show()
    current_mask = mask

    # The crowd can't push someone it doesn't notice
    if mask == masks.BLACK_MASK and pushed_by_crowd:
        regain_control()

    mask_timeout = true
    $MaskTimeout.start()

    StateMachine.on_mask_changed.emit(mask_names[current_mask])

func bounce():
    velocity.y = JUMP_VELOCITY

func death():
    SceneManager.goto_scene(get_tree().root.get_child(-1).name)

func boost(force):
    camera.shake_camera.emit(false)
    velocity = force

func lose_control(duration: float, by_crowd: bool = false):
    can_control = false
    pushed_by_crowd = by_crowd
    can_control_timeout.start(duration)

func regain_control():
    can_control_timeout.stop()
    can_control = true
    pushed_by_crowd = false

func _on_mask_timeout_ended():
    mask_timeout = false
func _on_can_control_timeout_ended():
    regain_control()
