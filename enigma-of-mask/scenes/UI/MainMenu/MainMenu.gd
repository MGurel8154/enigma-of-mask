extends Node

@onready var menu: Control = get_node("CanvasLayer/Menu")
@onready var settings: Control = get_node("CanvasLayer/Settings")
@onready var settings_button: Button = get_node("CanvasLayer/Menu/%Options")
@onready var back_button: Button = get_node("CanvasLayer/Settings/%Back")
@onready var start_button: Button = get_node("CanvasLayer/Menu/%Start")

@onready var master_slider: Slider = get_node("CanvasLayer/Settings/%MasterSlider")
@onready var music_slider: Slider = get_node("CanvasLayer/Settings/%MusicSlider")
@onready var env_slider: Slider = get_node("CanvasLayer/Settings/%EnvSlider")


func _ready():
  # Buttons
  start_button.pressed.connect(_on_start_button_pressed)
  settings_button.pressed.connect(_on_settings_button_pressed)
  back_button.pressed.connect(_on_back_button_pressed)

  # Sliders
  master_slider.value = db_to_linear(AudioServer.get_bus_volume_db(0))
  music_slider.value = db_to_linear(AudioServer.get_bus_volume_db(1))
  env_slider.value = db_to_linear(AudioServer.get_bus_volume_db(2))

  master_slider.value_changed.connect(_on_value_changed)
  music_slider.value_changed.connect(_on_value_changed)
  env_slider.value_changed.connect(_on_value_changed)

func _on_start_button_pressed():
  SceneManager.goto_scene("PresentingA")

func _on_settings_button_pressed():
  menu.hide()
  settings.show()

func _on_back_button_pressed():
  menu.show()
  settings.hide()

  AudioServer.set_bus_volume_db(0, linear_to_db(master_slider.value))
  AudioServer.set_bus_volume_db(1, linear_to_db(music_slider.value))
  AudioServer.set_bus_volume_db(2, linear_to_db(env_slider.value))

func _on_value_changed(value):
  AudioServer.set_bus_volume_db(0, linear_to_db(master_slider.value))
  AudioServer.set_bus_volume_db(1, linear_to_db(music_slider.value))
  AudioServer.set_bus_volume_db(2, linear_to_db(env_slider.value))
