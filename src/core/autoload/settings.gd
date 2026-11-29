class_name SettingsClass
extends Node

const DYSLEXIA_THEME := preload("res://src/resources/gui/dyslexia.theme")
const STANDARD_THEME := preload("res://src/resources/gui/standard.theme")

var save_file_exists: bool
var load_save_file: bool

var language: int

var master_volume: float
var music_volume: float
var sfx_volume: float
var mute: bool

var resolution: int
var fullscreen: bool

var dyslexia_font: bool
var subtitles: bool
var camera_shake: bool
var flickering_lights: bool
var click_drag: bool

func default_audio() -> void:
	master_volume = db_to_linear(0)
	music_volume = db_to_linear(-13)
	sfx_volume = db_to_linear(-1)
	mute = false
	
func default_graphic() -> void:
	language = 0
	resolution = 1
	fullscreen = false

func default_accessibility() -> void:
	dyslexia_font = false
	subtitles = true
	camera_shake = true
	flickering_lights = true
	click_drag = false
