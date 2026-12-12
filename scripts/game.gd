extends Node2D

@export var orb_scene: PackedScene
@export var meteor_scene: PackedScene

@onready var score_label: Label = $HUD/ScoreLabel
@onready var game_over_panel: Control = $HUD/GameOverPanel
@onready var orb_timer: Timer = $Timers/OrbTimer
@onready var meteor_timer: Timer = $Timers/MeteorTimer

const ONES: Array[String] = [
	"Zero", "One", "Two", "Three", "Four",
	"Five", "Six", "Seven", "Eight", "Nine"
]

const TEENS: Array[String] = [
	"Ten", "Eleven", "Twelve", "Thirteen", "Fourteen",
	"Fifteen", "Sixteen", "Seventeen", "Eighteen", "Nineteen"
]

const TENS: Array[String] = [
	"", "", "Twenty", "Thirty", "Forty",
	"Fifty", "Sixty", "Seventy", "Eighty", "Ninety"
]

var score := 0

func _ready() -> void:
	game_over_panel.visible = false
	_update_score_label()

func _on_orb_timer_timeout() -> void:
	var orb := orb_scene.instantiate()
	orb.position = Vector2(randf_range(-640.0, 640.0), -360.0)
	orb.collected.connect(_on_orb_collected)
	add_child(orb)

func _on_meteor_timer_timeout() -> void:
	var meteor := meteor_scene.instantiate()
	meteor.position = Vector2(randf_range(-640.0, 640.0), -360.0)
	meteor.fall_speed = randf_range(180.0, 320.0)
	meteor.hit_player.connect(_on_player_hit)
	add_child(meteor)

func _on_orb_collected() -> void:
	score += 1
	_update_score_label()

func _on_player_hit() -> void:
	orb_timer.stop()
	meteor_timer.stop()
	$Rocket.set_physics_process(false)
	game_over_panel.visible = true

func _on_restart_button_pressed() -> void:
	get_tree().reload_current_scene()

func _update_score_label() -> void:
	score_label.text = "Score: %s" % _score_to_words(score)

func _score_to_words(value: int) -> String:
	if value < 0:
		return str(value)
	if value < 10:
		return ONES[value]
	if value < 20:
		return TEENS[value - 10]
	if value < 100:
		var ten_word := TENS[value / 10.0]
		var remainder := value % 10
		if remainder == 0:
			return ten_word
		return "%s-%s" % [ten_word, ONES[remainder].to_lower()]
	if value < 1000:
		var hundred_word := "%s Hundred" % ONES[value / 100.0]
		var remainder := value % 100
		if remainder == 0:
			return hundred_word
		return "%s %s" % [hundred_word, _score_to_words(remainder)]
	return str(value)
