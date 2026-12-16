extends Area2D

var arrived: Array[Node2D] = []

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	
func _on_body_entered(body: Node2D) -> void:
	if Game.stage == Game.Stage.SCOUT and body is Player:
		body.set_physics_process(false)
		Hud.say("Mmm... SWEET! This is good. Teleporting home...")
		Game.stage = Game.Stage.GO_HOME
		get_tree().create_timer(2.0).timeout.connect(Game.go_to.bind(Game.KITCHEN))

	elif Game.stage == Game.Stage.HARVEST and body.is_in_group("ants") and body not in arrived:
		arrived.append(body)
		var ants := get_tree().get_nodes_in_group("ants")
		Hud.say("%d / %d ant at the sugar" % [arrived.size(), ants.size()])
		if arrived.size() == ants.size():
			for ant in ants:
				ant.get_node("Crumb").show()
			Game.stage = Game.Stage.RETURN
			Hud.say("Everyone grabbed the sugar !")
