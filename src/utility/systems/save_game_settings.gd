class_name SaveGameSettings
extends Node

@export var _save_state: ThothGameState
@export var _serializer: ThothSerializable

func _ready() -> void:
	if _save_state.save_exists() == true:
		_save_state.load_game_state()
		_save_state.get_game_variables(_serializer)
		Settings.save_file_exists = true
	else:
		Settings.default_audio()
		Settings.default_graphic()
		Settings.default_accessibility()
		Settings.save_file_exists = false
		
func save_settings() -> void:
	_save_state.set_game_variables(_serializer)
	_save_state.save_game_state()
	print("SAVE")
