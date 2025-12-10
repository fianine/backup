extends Control

var base_res = Vector2(1920, 1080)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var window_size = get_viewport_rect().size
	scale = window_size / base_res


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
