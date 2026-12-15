extends Control

@onready var game_over_rect: ColorRect = $GameOverRect

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SignalHub.game_over.connect(on_game_over)

func on_game_over() -> void:
	game_over_rect.show()
