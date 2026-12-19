extends Area2D

var inside: Array[Node2D] = []

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	
func _on_body_entered(body: Node2D) -> void:
	if body is Player and Game.stage == Game.Stage.GO_HOME:
		Game.go_to(Game.COLONY)
		
	elif Game.stage == Game.Stage.RETURN and body.is_in_group("ants") and body not in inside:
		inside.append(body)
		body.hide()
		if body is Player:
			var scout := body as Player
			scout.set_physics_process(false)
			scout.trail.push_front(global_position)
			scout.home = true
		var total := get_tree().get_nodes_in_group("ants").size()
		Hud.say("%d / %d ants home with sugar" % [inside.size(), total])
		if inside.size() == total:
			Game.finish_run()
			Hud.say("All the sugar is home ! The Queen is proud of you. YOU WIN !")
			get_tree().paused = true
			get_tree().create_timer(2.5).timeout.connect(Game.go_to.bind(Game.WIN))
