extends Node2D

func _ready() -> void:
	match Game.stage:
		Game.Stage.SCOUT:
			Hud.say("Something sweet is FAR FAR AWAY..... Go find it !")
		Game.Stage.GO_HOME:
			Hud.say("Back at the start ! Walk into the ant colony hole and tell the Queen !")
		Game.Stage.HARVEST:
			Hud.say("Lead EVERY ant to the sugar. You know the hurdles now !")
