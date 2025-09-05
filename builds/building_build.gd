extends StaticBody2D
class_name building_bilds

@export var sprite: Sprite2D
@export var building: PackedScene

func _process(delta: float) -> void:
	if GameState.curret_state == GameState.States.BUILDING:
		global_position.x = (round(float(get_global_mouse_position().x) / 50.0)) * 50
		global_position.y = (round(float(get_global_mouse_position().y) / 50.0)) * 50
		if Input.is_action_just_released("lcm"):
			var spawn = building.instantiate()
			spawn.global_position = global_position
			get_parent().add_child(spawn)
			GameState.curret_state = GameState.States.IN_GAME
			queue_free()
	else:
		queue_free()
