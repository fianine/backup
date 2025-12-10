extends Control

@onready var play_btn := $MarginContainer/VBoxContainer/PlayButton

func _ready() -> void:
	Ads.show_banner(true)
	play_btn.pressed.connect(_on_play_pressed)

func _on_play_pressed() -> void:
	$SfxClick.play()
	Ads.show_banner(false)
	get_tree().change_scene_to_file("res://scenes/Game.tscn")