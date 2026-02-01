extends Node2D

@export var center: Vector2 = Vector2(0, 0)
@export var expansion_speed: float = 100.0 
@export var fade_out_speed: float = 3.0
@export var spawn_interval: float = 0.5   
@export var max_radius: float = 200.0    
@export var circle_color = Color.BLUE

var circles: Array[Dictionary] = []
var timer: float = 0.0
var is_active: bool = true 
var triggered: bool = false

func _process(delta: float):
    if triggered:
        if not is_active:
            return 
        
        timer += delta
        if timer >= spawn_interval:
            circles.append({"r": 0.0, "a": 1.0})
            timer = 0.0

        for circle in circles:
            circle.r += expansion_speed * delta 
            if circles.size() > 0 and circles[0].r >= max_radius:
                circle.a -= fade_out_speed * delta

        if circles.size() > 0 and circles[0].a <= 0:
                circles.clear()
                is_active = false
                triggered = false
        
        queue_redraw()

func _draw():
    for circle in circles:     
        if circle.a > 0: 
            var color = Color(circle_color, circle.a)
            draw_arc(center, circle.r, PI, TAU, 64, color, 2.0, true)


func _on_area_2d_body_entered(body: Node2D) -> void:
    if body.name == "Character":
        triggered = true
        is_active = true
        await get_tree().create_timer(1).timeout
        body.change_to_mask(body.masks.NO_MASK, false)
        body.camera.shake_camera.emit(false)
