extends CharacterBody2D

signal hit

const LANES := [-240.0, 0.0, 240.0]
var lane_index := 1

var _swipe_start := Vector2.ZERO
var _swipe_threshold := 80.0

func _ready() -> void:
	_update_lane_position()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_left"):
		_move_lane(-1)
	elif event.is_action_pressed("ui_right"):
		_move_lane(1)

	if event is InputEventScreenTouch:
		var te := event as InputEventScreenTouch
		if te.pressed:
			_swipe_start = te.position
		else:
			var delta := te.position - _swipe_start
			#if abs(delta.x) > _swipe_threshold and abs(delta.x) > abs(delta.y):
				#_move_lane( (delta.x > 0.0) ? 1 : -1 )

func _move_lane(dir: int) -> void:
	lane_index = clamp(lane_index + dir, 0, LANES.size() - 1)
	_update_lane_position()

func _update_lane_position() -> void:
	var viewport := get_viewport_rect()
	global_position = Vector2(viewport.size.x * 0.5 + LANES[lane_index], viewport.size.y * 0.85)

func on_hit() -> void:
	emit_signal("hit")
