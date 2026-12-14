extends CanvasLayer

@onready var label: Label = $Label

func say(text: String) -> void:
	label.text = text
