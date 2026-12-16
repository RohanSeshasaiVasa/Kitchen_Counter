extends Line2D

@export var player: Player

func _ready() -> void:
	if Game.stage == Game.Stage.SCOUT:
		Game.scent.clear()
	points = Game.scent
	
func _physics_process(_delta: float) -> void:
	if Game.stage != Game.Stage.SCOUT:
		return
	var here := player.global_position
	if Game.scent.size() > 0 and here.distance_to(Game.scent[Game.scent.size() - 1]) < 8.0:
		return
	Game.scent.append(here)
	add_point(here)
