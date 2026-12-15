extends Control

@onready var game_over_rect: ColorRect = $GameOverRect

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("reload"):
		get_tree().reload_current_scene()

func _enter_tree() -> void:
	get_tree().paused = false

func _ready() -> void:
	SignalHub.game_over.connect(on_game_over)

func on_game_over() -> void:
	game_over_rect.show()
	get_tree().paused = true
