class_name Deck
extends RefCounted

const CARD_SCENE := preload("res://prefabs/card.tscn")

var cards: Array[Card] = []


func _init() -> void:
	reset()


func reset() -> void:
	cards.clear()

	for color in ["red", "yellow", "green", "blue"]:
		for number in range(10):
			cards.append(create_card(color, str(number)))

		for value in ["skip", "reverse", "+2"]:
			cards.append(create_card(color, value))

	for _index in range(2):
		cards.append(create_card("wild", "wild"))

	for _index in range(2):
		cards.append(create_card("black", "+4"))


func create_card(color: String, value: String) -> Card:
	var card: Card = CARD_SCENE.instantiate()
	card.set_card(color, value)
	return card
