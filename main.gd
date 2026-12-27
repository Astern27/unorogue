extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_node("Card").set_card("blue", "reverse")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
