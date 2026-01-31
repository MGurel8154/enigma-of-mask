extends Node2D

func _ready() -> void:
    StateMachine.on_mask_changed.connect(_on_mask_changed)

func _process(delta: float) -> void:

    if not $MaskTimeout.is_stopped():
        $CanvasLayer/VBoxContainer/TextureProgressBar.value = ceil(100.0 - ($MaskTimeout.time_left/2.0 * 100.0))

func _on_mask_changed(current_mask):
    var gm_setting: LabelSettings = $%GasMask.label_settings 
    var bm_setting: LabelSettings = $%BlackMask.label_settings 
    var md_setting: LabelSettings = $%MaskDown.label_settings 

    if current_mask == "gas_mask":
        gm_setting.font_color = Color.GREEN
        bm_setting.font_color = Color.WHITE
        md_setting.font_color = Color.WHITE
    if current_mask == "black_mask":
        gm_setting.font_color = Color.WHITE
        bm_setting.font_color = Color.GREEN
        md_setting.font_color = Color.WHITE
    if current_mask == "mask_down":
        gm_setting.font_color = Color.WHITE
        bm_setting.font_color = Color.WHITE
        md_setting.font_color = Color.GREEN

    $MaskTimeout.start()
    $CanvasLayer/VBoxContainer/TextureProgressBar.value = 0
