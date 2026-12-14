extends Node

enum Stage { SCOUT, GO_HOME, HARVEST }

const KITCHEN := "res://scenes/kitchen.tscn"
const COLONY := "res://scenes/colony.tscn"

var stage := Stage.SCOUT

func go_to(scene_path: String) -> void:
	get_tree().change_scene_to_file.call_deferred(scene_path)
