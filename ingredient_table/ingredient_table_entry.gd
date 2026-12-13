@tool
class_name IngredientTableEntry
extends Node

var selected: bool = false:
	set(value):
		selected = value
		if selected:
			_texture_rect.offset_transform_position.y = -3
		else:
			_texture_rect.offset_transform_position.y = 0

@onready var _button = %Button
@onready var _texture_rect = %TextureRect

@export var ingredient: Ingredient:
	set(value):
		ingredient = value
		if is_node_ready():
			_update_image()

var _outline_shader = load("res://assets/outline.gdshader")

func _ready():
	_texture_rect.texture = _texture_rect.texture.duplicate()
	_texture_rect.material = _texture_rect.material.duplicate()
	_update_image()
	_button.pressed.connect(func(): 
		selected = not selected
	)
	_button.mouse_entered.connect(_on_button_mouse_entered)
	_button.mouse_exited.connect(_on_button_mouse_exited)
	
func _on_button_mouse_entered() -> void:
	_texture_rect.material.set_shader_parameter("width", 1.0)

func _on_button_mouse_exited() -> void:
	_texture_rect.material.set_shader_parameter("width", 0.0)

func _update_image() -> void:
	if ingredient != null:
		_texture_rect.texture.atlas = load(ingredient.image_path)
