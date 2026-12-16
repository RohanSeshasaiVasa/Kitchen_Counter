extends Area2D

func _ready() -> void:
	Hud.say("You are inside the colony. Walk up to the queen.")
	body_entered.connect(_on_body_entered)
	
func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		body.set_physics_process(false)
		Hud.say("Queen: Sugar !!? Take our workers and bring it ALL home !")
		Game.stage = Game.Stage.HARVEST
		get_tree().create_timer(2.5).timeout.connect(Game.go_to.bind(Game.KITCHEN))
