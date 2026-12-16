extends CanvasLayer

@onready var label: Label = $Label
@onready var lost: Label = $Lost

func _process(_delta: float) -> void:
	lost.text = "Ants lost: %d" % Game.ants_lost

func say(text: String) -> void:
	label.text = text
