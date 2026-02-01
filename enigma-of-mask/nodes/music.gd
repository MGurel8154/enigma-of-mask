extends AudioStreamPlayer

# Müzik dosyasını burada yükle
var level_music = preload("res://music/level_music.wav")

func start_level_music():
    stream = level_music
    play()

func stop_music():
    stop()
