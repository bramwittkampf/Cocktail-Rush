@tool
class_name IngredientTableEntry
extends Node

var selected: bool = false

@onready var _button = %Button
@onready var _texture_rect = %TextureRect

@export var ingredient: Ingredient:
	set(value):
		ingredient = value
		if is_node_ready():
			_update_image()

func _ready():
	_texture_rect.texture = _texture_rect.texture.duplicate()
	_update_image()
	_button.pressed.connect(func(): 
		selected = not selected
		if selected:
			_texture_rect.offset_transform_position.y = -3
		else:
			_texture_rect.offset_transform_position.y = 0
	)

func _update_image() -> void:
	_texture_rect.texture.atlas = load(ingredient.image_path)
