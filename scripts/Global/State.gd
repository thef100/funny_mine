extends Node

enum States { IN_GAME, SELECTION, TO_SELECTION, PAUSE, BUILDING }

var curret_state : States = States.BUILDING
#in_game это когда просто игрок наблюдает за рабочими
#selection это когда игрок выбрал что-то
#to_selection это когда игрок выбирает что-то для кого-то. Например: когда выбрал рабочего и ему выбирает работу
#pause ну думаю тут каждый еблан поймёт


func _process(delta: float) -> void:
	match curret_state:
		States.SELECTION:
			if Global.selected == null and !Global.none_selected:
				Global.none_selected = true
			elif Global.none_selected:
				curret_state = States.IN_GAME
				Global.none_selected = false
