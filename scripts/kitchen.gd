extends Node2D

const PX_PER_STEP := 4.0

func _ready() -> void:
	match Game.stage:
		Game.Stage.SCOUT:
			Hud.say("Something sweet is FAR FAR AWAY..... Go find it !")
		Game.Stage.GO_HOME:
			Hud.say("Back at the start ! Walk into the ant colony hole and tell the Queen !")
		Game.Stage.HARVEST:
			Hud.say("Lead EVERY ant to the sugar. You know the hurdles now !")
			Hud.tip_once("line", "NEW SKILL: Wait & Come", "Press SPACE to make your workers WAIT. \nWalk the scout ahead and watch a hurdle's timing, \nthen press SPACE again: they hurry along your path to catch up !")
		Game.Stage.RETURN:
			Hud.say("Carry the sugar home to the colony hole. Same hurdles, other way !")
			for ant: Node2D in get_tree().get_nodes_in_group("ants"):
				ant.global_position = $SugarJar.global_position
				ant.get_node("Crumb").show()
		
	if Game.stage in [Game.Stage.SCOUT, Game.Stage.GO_HOME]:
		$Followers.queue_free()
	
	if Game.stage == Game.Stage.SCOUT and not Game.intro_done:
		Game.intro_done = true
		_play_intro()
	var has_workers := Game.stage in [Game.Stage.HARVEST, Game.Stage.RETURN]
	Hud.show_line("Workers: FOLLOW (Space to wait)" if has_workers else "")
		
func _play_intro() -> void:
	var cam: Camera2D = $Player/Camera2D
	var normal_zoom := cam.zoom
	cam.zoom = Vector2(0.72, 0.72)
	cam.offset = $SugarJar.global_position - $Player.global_position
	$Player.set_physics_process(false)
	var tween := create_tween().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	tween.tween_interval(1.5)
	tween.tween_property(cam, "offset", Vector2.ZERO, 3.0)
	tween.parallel().tween_property(cam, "zoom", normal_zoom, 3.0)
	tween.tween_callback($Player.set_physics_process.bind(true))

func _process(_delta: float) -> void:
	var to_sugar := Game.stage in [Game.Stage.SCOUT, Game.Stage.HARVEST]
	var target: Node2D = $SugarJar if to_sugar else $ColonyHole
	var steps := int($Player.global_position.distance_to(target.global_position) / PX_PER_STEP)
	var place := "Sugar" if to_sugar else "Home"
	Hud.show_distance("%s: %d ant-steps away" % [place, steps])
	
func _exit_tree() -> void:
	Hud.show_distance("")
	Hud.show_line("")
