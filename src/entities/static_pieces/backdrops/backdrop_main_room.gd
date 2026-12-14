extends Backdrop

@onready var _nav_mother: CanvasGroup = %StaticRoot/Navigation
@onready var _bench: Sprite2D = $JustBench
@onready var _terminal: Sprite2D = $JustTerminal
@onready var _chute: Sprite2D = $JustChute

func _ready() -> void:
	await get_tree().process_frame
	for child in _nav_mother.get_children():
		child.mouse_event.connect(_highlight_child)
	
func enter_backdrop() -> void:
	super()
	for i in [_bench, _terminal, _chute]:
		i.material = Style.OUTLINE_MAT
	
func _highlight_child(active: bool, area: String) -> void:
	if !visible or get_viewport().is_processing_input():
		return
	
	var sprite: Sprite2D = null
	if area == "Bench":
		sprite = _bench
	elif area == "Terminal":
		sprite = _terminal
	elif area == "Chute":
		sprite = _chute
		
	if sprite != null and active:
		sprite.material = Style.SQUIGGLE_MAT
	elif sprite != null:
		sprite.material = Style.OUTLINE_MAT
