extends Node

const SAVE_PATH : String = "user://sky_enc.cfg"
const SECTION : String = "game"
const VALUE_KEY : String = "high_score"
const PW : String = "abcdefgh"

var high_score: int = 0

func _enter_tree() -> void:
	load_score()

func _ready() -> void:
	SignalHub.game_over.connect(on_game_over)
	SignalHub.new_height.connect(on_new_height)
	
func on_game_over() -> void:
	save_score()

func on_new_height(height: int) -> void :
	if height > high_score: 
		high_score = height

func save_score() -> void:
	var config: ConfigFile = ConfigFile.new()
	config.set_value(SECTION, VALUE_KEY, high_score)
	config.save_encrypted_pass(SAVE_PATH, PW)

func load_score() -> void:
	var config: ConfigFile = ConfigFile.new()
	if config.load_encrypted_pass(SAVE_PATH, PW) == OK:
		high_score = config.get_value(SECTION, VALUE_KEY, 0)
