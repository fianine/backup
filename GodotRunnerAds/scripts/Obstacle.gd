extends Area2D

@export var speed := 500.0

func _ready() -> void:
	area_entered.connect(_on_area_entered)

func _process(delta: float) -> void:
	global_position.y += speed * delta
	var h := get_viewport_rect().size.y
	if global_position.y > h + 100.0:
		queue_free()

func _on_area_entered(a: Area2D) -> void:
	if a.is_in_group("player"):
		var p = a.get_parent()
		if p and p.has_method("on_hit"):
			p.on_hit()