class_name CocktailIntroductionScreen
extends MarginContainer

const PLUS_SIGN_IMAGE = preload("res://assets/+.png")
const EQUAL_SIGN_IMAGE = preload("res://assets/=.png")
const OUTLINE_SHADER = preload("res://assets/outline.gdshader")

signal closed

@export var cocktail: Cocktail:
	set(value):
		cocktail = value
		if is_node_ready():
			update_introduction()

var _item_outline_shader_material = ShaderMaterial.new()
var _nodes: Array[Node] = []

@onready var _h_box_container = %HBoxContainer
@onready var _button = %Button

func _ready() -> void:
	_button.pressed.connect(func():
		visible = false
		closed.emit()
		)
	update_introduction()

func update_introduction() -> void:
	_clear_nodes()
	if cocktail == null: return
	_item_outline_shader_material.shader = OUTLINE_SHADER
	_item_outline_shader_material.set_shader_parameter("width", 1.0)
	_item_outline_shader_material.set_shader_parameter("color", Color.from_string("#F2E6D0", Color.WHITE))
	
	for index in cocktail.ingredients.size():
		var ingredient := cocktail.ingredients[index]
		if index != 0:
			_add_node(_create_sign_node(PLUS_SIGN_IMAGE))
		_add_node(_create_item_texture_rect(ingredient))
	_add_node(_create_sign_node(EQUAL_SIGN_IMAGE))
	_add_node(_create_item_texture_rect(cocktail))

func _create_item_texture_rect(item: Item) -> TextureRect:
	var texture_rect := _create_texture_rect(load(item.image_path))
	texture_rect.material = _item_outline_shader_material
	return texture_rect

func _create_texture_rect(texture: Texture2D) -> TextureRect:
	var texture_rect = TextureRect.new()
	texture_rect.texture = texture
	return texture_rect

func _create_sign_node(texture: Texture2D) -> Node:
	var texture_rect := _create_texture_rect(texture)
	texture_rect.modulate = "#F2E6D0"
	var aspect_ratio_container := AspectRatioContainer.new()
	aspect_ratio_container.add_child(texture_rect)
	return aspect_ratio_container

func _create_label(text: String) -> Label:
	var label = Label.new()
	label.text = text
	return label

func _add_node(node: Node) -> void:
	_nodes.append(node)
	_h_box_container.add_child(node)

func _clear_nodes() -> void:
	for node in _nodes:
		node.queue_free()
	_nodes.clear()
