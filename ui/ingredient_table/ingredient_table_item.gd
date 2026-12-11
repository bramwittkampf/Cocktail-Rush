@tool
class_name IngredientTableItem
extends Node

signal selected

@onready var _button = %Button
@onready var _ingredient_display = %IngredientDisplay

@export var image_size: Vector2:
	set(value):
		image_size = value
		if is_node_ready():
			_ingredient_display.image_size = image_size

@export var ingredient: Ingredient:
	set(value):
		ingredient = value
		if is_node_ready():
			_ingredient_display.ingredient = ingredient

func _ready():
	_ingredient_display.ingredient = ingredient
	_ingredient_display.image_size = image_size
	_button.pressed.connect(func(): selected.emit())
