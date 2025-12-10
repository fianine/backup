extends Node2D

@export var obstacle_scene: PackedScene
@export var start_spawn_interval := 1.2
@export var min_spawn_interval := 0.5
@export var obstacle_speed := 500.0
@export var speed_step := 60.0

var score := 0
var is_dead := false
var can_continue := true

@onready var player := $Player
@onready var ui := $UI
@onready var spawn_timer: Timer = $SpawnTimer
@onready var speed_timer: Timer = $SpeedTimer

func _ready() -> void:
	score = 0
	is_dead = false
	can_continue = true
	ui.set_score(score)

	player.connect("hit", Callable(self, "_on_player_hit"))
	spawn_timer.timeout.connect(_on_spawn_timer)
	speed_timer.timeout.connect(_on_speed_timer)
	ui.continue_requested.connect(_on_continue_requested)

	spawn_timer.wait_time = start_spawn_interval

func _process(delta: float) -> void:
	if not is_dead:
		score += int(100 * delta)
		ui.set_score(score)

func _on_spawn_timer() -> void:
	if is_dead:
		return
	if not obstacle_scene:
		return
	var lanes = [-240.0, 0.0, 240.0]
	var lane_x = lanes[randi() % lanes.size()]

	var o = obstacle_scene.instantiate()
	add_child(o)

	var vp = get_viewport_rect()
	o.global_position = Vector2(vp.size.x * 0.5 + lane_x, -100.0)
	o.speed = obstacle_speed

func _on_speed_timer() -> void:
	spawn_timer.wait_time = max(min_spawn_interval, spawn_timer.wait_time - 0.1)
	obstacle_speed += speed_step

func _on_player_hit() -> void:
	if is_dead:
		return
	is_dead = true
	$SfxHit.play()
	spawn_timer.stop()
	speed_timer.stop()

	if can_continue:
		ui.show_continue_dialog()
	else:
		_game_over()

func _on_continue_requested() -> void:
	if not is_dead:
		return
	$SfxReward.play()
	can_continue = false
	is_dead = false

	for c in get_children():
		if c != player and c != ui and c is Area2D:
			c.queue_free()

	spawn_timer.start()
	speed_timer.start()

func _game_over() -> void:
	Ads.try_show_interstitial()
	await get_tree().create_timer(0.6).timeout
	get_tree().reload_current_scene()