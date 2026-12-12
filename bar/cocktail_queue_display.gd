class_name CocktailQueueDisplay
extends HBoxContainer

const _ITEM_DISPLAY := preload("res://ui/item_display.tscn")

var _cocktail_displays: Array[ItemDisplay] = []

func update_queue(cocktail_queue: Array[Cocktail]):
	var _cocktail_displays_max_index = _cocktail_displays.size() - 1
	for index in range(cocktail_queue.size()):
		var cocktail = cocktail_queue[index]
		if _cocktail_displays_max_index < index:
			add_cocktail_display(cocktail)
		else:
			_cocktail_displays[index].item = cocktail
	 
	if cocktail_queue.size() < _cocktail_displays.size():
		for index in range(cocktail_queue.size(), _cocktail_displays.size()):
			_cocktail_displays.pop_at(index).queue_free()

func add_cocktail_display(cocktail: Cocktail) -> void:
	var display = _ITEM_DISPLAY.instantiate()
	display.item = cocktail
	
	_cocktail_displays.append(display)
	add_child(display)
