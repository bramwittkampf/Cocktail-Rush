class_name CocktailQueueDisplayEntry
extends Node

@onready var _texture_rect := %TextureRect

@export var cocktail: Cocktail:
	set(value):
		cocktail = value
		if is_node_ready():
			_update_image()

func _ready():
	_update_image()

func _update_image() -> void:
	if _texture_rect == null: return
	_texture_rect.texture = load(cocktail.image_path)
