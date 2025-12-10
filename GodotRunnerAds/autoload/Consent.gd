extends Node

signal consent_resolved(personalized: bool)

var _resolved := false
var _personalized := false

func _ready() -> void:
	await get_tree().process_frame
	request_consent()

func request_consent() -> void:
	# If your AdMob plugin exposes UMP, call it here.
	# Fallback: treat as non-personalized for safety.
	#if Engine.has_singleton("GodotAdMob") and GodotAdMob.has_method("request_consent"):
		#GodotAdMob.request_consent(self, "_on_consent_plugin_result")
	#else:
		_resolved = true
		_personalized = false
		emit_signal("consent_resolved", _personalized)

func _on_consent_plugin_result(status: int, personalized: bool) -> void:
	_resolved = true
	_personalized = personalized
	emit_signal("consent_resolved", _personalized)
