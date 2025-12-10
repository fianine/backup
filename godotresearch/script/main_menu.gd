extends Node

@onready var music = $backsound
@onready var pressedSfx = $pressedSfx

func _ready():
	if not music.playing:
		music.play()

func stop_music():
	music.stop()
	
func fade_out_music():
	var tween = get_tree().create_tween()
	tween.tween_property(music, "volume_db", -40, 1.5) # turun 40db dalam 1.5 detik
	tween.finished.connect(func(): music.stop())

func _on_start_game_pressed() -> void:
	if pressedSfx:
		pressedSfx.play()
		pressedSfx.finished.connect(_go_to_next_scene, CONNECT_ONE_SHOT)
	else:
		_go_to_next_scene()

func _go_to_next_scene():
	get_tree().change_scene_to_file("res://Chapters/Scenes/chapter_1.tscn")

func _on_options_pressed() -> void:
	print("Options")
	
func _on_quit_game_pressed() -> void:
	get_tree().quit()
