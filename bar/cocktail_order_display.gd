class_name CocktailOrderDisplay
extends Node

signal selected

@export var cocktail: Cocktail:
	set(value):
		cocktail = value
		if is_node_ready():
			_update_image()

@onready var _button := %Button
@onready var _texture_rect := %TextureRect

func _ready():
	_button.pressed.connect(func(): selected.emit())
	_update_image()

func _update_image() -> void:
	if _texture_rect == null: return
	_texture_rect.texture = load(cocktail.image_path)
