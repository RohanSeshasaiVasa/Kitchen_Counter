extends Area2D

@export var id := ""
@export var heading := ""
@export_multiline var text := ""
@export var only_with_workers := true

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	var right_trip := Game.stage in [Game.Stage.HARVEST, Game.Stage.RETURN] or not only_with_workers
	if body is Player and right_trip:
		Hud.tip_once(id, heading, text)
