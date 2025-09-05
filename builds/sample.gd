extends StaticBody2D
class_name Build

enum Build_type {production, recycling}

@export var workers: Array[Node]
@export var max_workers: int
@export var cost: int
@export var type: Build_type
@export var worker_animation: Animation
@export var about_pannel: Panel
@export var sprite: Sprite2D
@export var selection_area: Area2D


var i_am_selected: bool = false

func _ready() -> void:
	selection_area.area_entered.connect(_on_cursor_entered)
	selection_area.area_exited.connect(_on_cursor_exited)

func _on_cursor_entered(area: Area2D):
	i_am_selected = true
	sprite.modulate = Color(0,0,0.5)
func _on_cursor_exited(area: Area2D):
	i_am_selected = false
	sprite.modulate = Color(1.0,1.0,1.0,1.0)

func _process(delta: float) -> void:
	print(GameState.curret_state)
	match GameState.curret_state:
		GameState.States.SELECTION:
			if Global.selected == $".":
				print("хуй")
				about_pannel.visible = true
			else:
				print("пизда")
				about_pannel.visible = false
	
	if Input.is_action_just_released("lcm") and i_am_selected:
		GameState.curret_state = GameState.States.SELECTION
		Global.selected = $"."
	elif Input.is_action_just_released("lcm") and !i_am_selected:
		if Global.selected == $".":
			Global.selected = null
