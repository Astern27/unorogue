class_name Card
extends Node2D

func set_card(color: String, value: String) -> void:
	get_node("Back").texture = load("res://assets/%sBack.png" % color)
	if color == "wild":
		get_node("Icon").texture = null
	else:
		get_node("Icon").texture = load("res://assets/%s.png" % value)
