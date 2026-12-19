extends Control

func _ready() -> void:
	Hud.hide()
	$Menu/Start.grab_focus()
	$Menu/Start.pressed.connect(_on_start)
	$Menu/Quit.pressed.connect(get_tree().quit)
	$Menu/Best.text = "Best time: " + Game.time_text(Game.best_time) if Game.best_time > 0.0 else "No best time yet"

func _on_start() -> void:
	Hud.show()
	Game.start_run()
	Game.go_to(Game.KITCHEN)
	
