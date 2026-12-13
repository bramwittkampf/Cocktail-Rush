class_name OrderDisplay
extends MarginContainer

signal selected

var order: Order:
	set(value):
		order = value
		if is_node_ready():
			_update_image()
			_update_progress_bar()

@onready var _button := %Button
@onready var _texture_rect := %TextureRect
@onready var _progress_bar := %ProgressBar
@onready var _animation_player := %AnimationPlayer

func _ready():
	_texture_rect.material = _texture_rect.material.duplicate()
	_button.pressed.connect(func(): selected.emit())
	_button.mouse_entered.connect(_on_button_mouse_entered)
	_button.mouse_exited.connect(_on_button_mouse_exited)
	_update_image()
	_update_progress_bar()

func _process(delta: float) -> void:
	_progress_bar.value = order.timer.time_left
	var low_on_time = order.timer.time_left < Bar.LOW_TIME_THRESHOLD
	if low_on_time:
		if not _animation_player.is_playing():
			_animation_player.play("time_low")
	else:
		if _animation_player.is_playing():
			_animation_player.play("RESET")

func _update_progress_bar() -> void:
	_progress_bar.max_value = order.timer.wait_time

func _update_image() -> void:
	if _texture_rect == null: return
	if order.cocktail == null:
		_button.disabled = true
		modulate = Color.from_rgba8(255,255,255,0)
		_texture_rect.texture = null # random texture to keep size
	else:
		_texture_rect.texture = load(order.cocktail.image_path)
		_button.disabled = false
		modulate = Color.from_rgba8(255,255,255,255)

func _on_button_mouse_entered() -> void:
	_texture_rect.material.set_shader_parameter("width", 1.0)

func _on_button_mouse_exited() -> void:
	_texture_rect.material.set_shader_parameter("width", 0.0)
