extends Node2D

func _ready() -> void:
	match Game.stage:
		Game.Stage.SCOUT:
			Hud.say("Something sweet is FAR FAR AWAY..... Go find it !")
		Game.Stage.GO_HOME:
			Hud.say("Back at the start ! Walk into the ant colony hole and tell the Queen !")
		Game.Stage.HARVEST:
			Hud.say("Lead EVERY ant to the sugar. You know the hurdles now !")
		Game.Stage.RETURN:
			Hud.say("Carry the sugar home to the colony hole. Same hurdles, other way !")
			for ant: Node2D in get_tree().get_nodes_in_group("ants"):
				ant.global_position = $SugarJar.global_position
				ant.get_node("Crumb").show()
		
	if Game.stage in [Game.Stage.SCOUT, Game.Stage.GO_HOME]:
		$Followers.queue_free()
