class_name OrderDisplay
extends MarginContainer

signal selected

var order: Order:
	set(value):
		order = value
		if is_node_ready():
			_update_image()

@onready var _button := %Button
@onready var _texture_rect := %TextureRect

func _ready():
	_button.pressed.connect(func(): selected.emit())
	_update_image()

func _update_image() -> void:
	if _texture_rect == null: return
	if order.cocktail == null:
		_button.disabled = true
		modulate = Color.from_rgba8(255,255,255,0)
		_texture_rect.texture = load("res://assets/cocktails/images/aperol_spritz.png") # random texture to keep size
	else:
		_texture_rect.texture = load(order.cocktail.image_path)
		_button.disabled = false
		modulate = Color.from_rgba8(255,255,255,255)
