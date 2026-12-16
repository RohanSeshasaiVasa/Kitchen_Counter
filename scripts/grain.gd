extends Area2D

func _ready() -> void:
	if Game.stage != Game.Stage.SCOUT:
		queue_free()
		return
	body_entered.connect(_on_body_entered)
	
func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		queue_free()
