extends Node2D

@onready var back: Sprite2D = $Back
@onready var icon: Sprite2D = $Icon

func set_card(color: String, value: String) -> void:
	back.texture = load("res://assets/%sBack.png" % color)
	if color == "wild":
		icon.texture = null
	else:
		icon.texture = load("res://assets/%s.png" % value)
