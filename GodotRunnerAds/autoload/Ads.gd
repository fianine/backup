extends Node

const ADMOB_APP_ID := "ca-app-pub-XXXXXXXXXXXXXXXX~YYYYYYYYYY"
const UNIT_BANNER := "ca-app-pub-XXXXXXXXXXXXXXXX/BBBBBBBBBB"
const UNIT_INTERSTITIAL := "ca-app-pub-XXXXXXXXXXXXXXXX/IIIIIIIIII"
const UNIT_REWARDED := "ca-app-pub-XXXXXXXXXXXXXXXX/RRRRRRRRRR"

var interstitial_ready := false
var rewarded_ready := false
var banner_shown := false

const INTERSTITIAL_COOLDOWN := 120.0
var _last_interstitial_time := -9999.0

var non_personalized := true

func _ready() -> void:
	if has_node("/root/Consent"):
		var c = get_node("/root/Consent")
		c.consent_resolved.connect(_on_consent_resolved)
	else:
		_on_consent_resolved(false)

func _on_consent_resolved(personalized: bool) -> void:
	non_personalized = not personalized
	init()

func init() -> void:
	if not Engine.has_singleton("GodotAdMob"):
		push_warning("AdMob plugin not found; ads disabled (dev mode).")
		return

	#GodotAdMob.init(ADMOB_APP_ID, non_personalized)

	#if GodotAdMob.has_signal("on_banner_loaded"):
		#GodotAdMob.connect("on_banner_loaded", Callable(self, "_on_banner_loaded"))
	#if GodotAdMob.has_signal("on_interstitial_loaded"):
		#GodotAdMob.connect("on_interstitial_loaded", Callable(self, "_on_interstitial_loaded"))
	#if GodotAdMob.has_signal("on_interstitial_closed"):
		#GodotAdMob.connect("on_interstitial_closed", Callable(self, "_on_interstitial_closed"))
	#if GodotAdMob.has_signal("on_rewarded_loaded"):
		#GodotAdMob.connect("on_rewarded_loaded", Callable(self, "_on_rewarded_loaded"))
	#if GodotAdMob.has_signal("on_rewarded_earned"):
		#GodotAdMob.connect("on_rewarded_earned", Callable(self, "_on_rewarded_earned"))
	#if GodotAdMob.has_signal("on_rewarded_closed"):
		#GodotAdMob.connect("on_rewarded_closed", Callable(self, "_on_rewarded_closed"))

	#load_banner()
	load_interstitial()
	load_rewarded()

# Banner
#func load_banner() -> void:
	#if Engine.has_singleton("GodotAdMob"):
		#GodotAdMob.load_banner(UNIT_BANNER, "BOTTOM")

func show_banner(show: bool) -> void:
	if not Engine.has_singleton("GodotAdMob"): return
	if show:
		#GodotAdMob.show_banner()
		banner_shown = true
	else:
		#GodotAdMob.hide_banner()
		banner_shown = false

func _on_banner_loaded() -> void:
	pass

# Interstitial
func load_interstitial() -> void:
	if Engine.has_singleton("GodotAdMob"):
		interstitial_ready = false
		#GodotAdMob.load_interstitial(UNIT_INTERSTITIAL)

func try_show_interstitial() -> bool:
	if not Engine.has_singleton("GodotAdMob"): return false
	if not interstitial_ready: return false
	if (Time.get_ticks_msec() / 1000.0) - _last_interstitial_time < INTERSTITIAL_COOLDOWN:
		return false
	#GodotAdMob.show_interstitial()
	interstitial_ready = false
	_last_interstitial_time = Time.get_ticks_msec() / 1000.0
	return true

func _on_interstitial_loaded() -> void:
	interstitial_ready = true

func _on_interstitial_closed() -> void:
	load_interstitial()

# Rewarded
var _reward_pending_callback: Callable = Callable()

func load_rewarded() -> void:
	if Engine.has_singleton("GodotAdMob"):
		rewarded_ready = false
		#GodotAdMob.load_rewarded(UNIT_REWARDED)

func show_rewarded(on_reward: Callable) -> bool:
	if not Engine.has_singleton("GodotAdMob"): return false
	if not rewarded_ready: return false
	_reward_pending_callback = on_reward
	#GodotAdMob.show_rewarded()
	rewarded_ready = false
	return true

func _on_rewarded_loaded() -> void:
	rewarded_ready = true

func _on_rewarded_earned(amount: float = 1.0, type: String = "reward") -> void:
	if _reward_pending_callback.is_valid():
		_reward_pending_callback.call()

func _on_rewarded_closed() -> void:
	load_rewarded()
