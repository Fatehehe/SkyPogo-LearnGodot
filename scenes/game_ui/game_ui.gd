extends Control

@onready var game_over_rect: ColorRect = $GameOverRect
@onready var score_label: Label = $MC/ScoreLabel
@onready var high_score_label: Label = $MC/HighScoreLabel

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("reload"):
		get_tree().reload_current_scene()

func _enter_tree() -> void:
	get_tree().paused = false

func _ready() -> void:
	SignalHub.game_over.connect(on_game_over)
	SignalHub.new_height.connect(on_new_height)
	high_score_label.text = "Best: %04d" % ScoreManager.high_score

func on_game_over() -> void:
	game_over_rect.show()
	get_tree().paused = true

func on_new_height(height: int) -> void:
	score_label.text = "%04d" %height
