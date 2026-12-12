@tool
class_name ItemDisplay
extends VBoxContainer

@onready var _image = %Image
@onready var _name = %Name

@export var item: Item:
	set(value):
		item = value
		if is_node_ready():
			_update_display()

var lift_image: bool = false:
	set(value):
		lift_image = value
		if lift_image:
			_image.offset_transform_position.y = -_image.size.y/3
		else:
			_image.offset_transform_position.y = 0

func _ready():
	_update_display()

func _update_display():
	if item != null:
		_image.texture = load(item.image_path)
		_name.text = item.name
	else:
		_name.text = ""
		_image.texture = null
