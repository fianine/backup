extends Button

@onready var hoverSfx = $hoverSfx
@onready var pressedSfx = $pressedSfx

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	
func _on_mouse_entered() -> void:
	if hoverSfx:
		hoverSfx.play()

func _on_pressed() -> void:
	if pressedSfx:
		pressedSfx.play()
