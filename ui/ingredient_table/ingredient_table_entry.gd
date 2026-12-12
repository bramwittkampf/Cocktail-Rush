@tool
class_name IngredientTableEntry
extends Node

var selected: bool = false

@onready var _button = %Button
@onready var _item_display = %ItemDisplay

@export var image_size: Vector2:
	set(value):
		image_size = value
		if is_node_ready():
			_item_display.image_size = image_size

@export var ingredient: Ingredient:
	set(value):
		ingredient = value
		if is_node_ready():
			_item_display.item = ingredient

func _ready():
	_item_display.item = ingredient
	_item_display.image_size = image_size
	_button.pressed.connect(func(): 
		selected = not selected
		_item_display.lift_image = selected
	)

func _update_image_lift():
	_item_display.lift_image = true
