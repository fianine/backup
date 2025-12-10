extends Button

@onready var hoverSfx = $hoverSfx
@onready var pressedSfx = $pressedSfx

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass # Replce with function body.

func _on_mouse_entered() -> void:
	if hoverSfx:
		hoverSfx.play()
