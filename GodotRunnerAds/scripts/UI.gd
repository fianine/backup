extends CanvasLayer

signal continue_requested

@onready var score_label: Label = $MarginContainer/HBoxContainer/ScoreLabel
@onready var continue_dialog: AcceptDialog = $ContinueDialog
@onready var watch_ad_btn: Button = $ContinueDialog/WatchAdButton

func _ready() -> void:
	watch_ad_btn.pressed.connect(_on_watch_ad_pressed)

func set_score(v: int) -> void:
	score_label.text = str(v)

func show_continue_dialog() -> void:
	continue_dialog.popup_centered()

func _on_watch_ad_pressed() -> void:
	var ok := Ads.show_rewarded(Callable(self, "_on_rewarded"))
	if not ok:
		watch_ad_btn.disabled = true
		watch_ad_btn.text = "Iklan belum siap"

func _on_rewarded() -> void:
	continue_dialog.hide()
	emit_signal("continue_requested")