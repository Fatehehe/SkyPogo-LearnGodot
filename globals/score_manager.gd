extends Node

var high_score: int = 0

func _ready() -> void:
	SignalHub.new_height.connect(on_new_height)

func on_new_height(height: int) -> void :
	if height > high_score: 
		high_score = height
