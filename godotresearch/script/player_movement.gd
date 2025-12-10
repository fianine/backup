extends AnimatedSprite2D

@export var speed: float = 200.0
@export var attack_key: String = "ui_accept" # default: [Space] atau [Enter]
@export var gravity: float = 500.0

var is_attacking: bool = false

func _ready() -> void:
	if sprite_frames.has_animation("idle"):
		animation = "idle"
		play()

func _process(delta: float) -> void:
	# Jika sedang menyerang, jangan bisa gerak
	if is_attacking:
		if Input.is_action_just_released(attack_key):
			stop_attack()
		return

	var dir := Input.get_axis("ui_left", "ui_right")

	if Input.is_action_just_pressed(attack_key):
		_do_attack()
		return

	if dir != 0:
		if sprite_frames.has_animation("walk"):
			if animation != "walk":
				animation = "walk"
				play()
		flip_h = dir < 0
		position.x += dir * speed * delta
	else:
		if sprite_frames.has_animation("idle"):
			if animation != "idle":
				animation = "idle"
				play()

func _do_attack() -> void:
	if sprite_frames.has_animation("attack"):
		is_attacking = true
		animation = "attack"
		play()

		# connect sinyal "animation_finished" sekali saja
		if not is_connected("animation_finished", Callable(self, "_on_anim_finished")):
			connect("animation_finished", Callable(self, "_on_anim_finished"))

func _on_anim_finished() -> void:
	if animation == "attack":
		is_attacking = false
		# Kembali ke idle setelah attack selesai
		if sprite_frames.has_animation("idle"):
			animation = "idle"
			play()

func stop_attack() -> void:
	if is_attacking:
		is_attacking = false
		if sprite_frames.has_animation("idle"):
			animation = "idle"
			play()
