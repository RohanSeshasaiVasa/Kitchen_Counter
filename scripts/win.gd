extends Control

func _ready() -> void:
	get_tree().paused = false
	Hud.hide()
	$Menu/Time.text = "Time: " + Game.time_text(Game.run_time) + ("   NEW BEST!" if Game.new_best else "")
	$Menu/Lost.text = "Ants lost: %d" % Game.ants_lost
	$Menu/Best.text = "Best time: " + Game.time_text(Game.best_time)
	$Menu/Again.grab_focus()
	$Menu/Again.pressed.connect(_on_again)
	$Menu/Back.pressed.connect(Game.go_to.bind(Game.TITLE))
	
func _on_again() -> void:
	Hud.show()
	Game.start_run()
	Game.go_to(Game.KITCHEN)
