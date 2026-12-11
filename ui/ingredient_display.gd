@tool
class_name IngredientDisplay
extends Control

@onready var _image = %Image
@onready var _name = %Name

@export var image_size: Vector2:
	set(value):
		image_size = value
		if is_node_ready():
			_update_image_size()

@export var ingredient: Ingredient:
	set(value):
		ingredient = value
		if is_node_ready():
			_update_display()

func _ready():
	_update_image_size()
	_update_display()

func _update_display():
	if ingredient != null:
		_image.texture = load(ingredient.image_path)
		_name.text = ingredient.name
	else:
		_image.texture = null
		_name.text = ""

func _update_image_size():
	_image.custom_minimum_size = image_size
