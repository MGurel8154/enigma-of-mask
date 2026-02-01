extends Node2D

func _ready():
    if not Music.playing:
        Music.start_level_music() 

