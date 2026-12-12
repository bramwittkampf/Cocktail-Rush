class_name CocktailQueueDisplay
extends HBoxContainer

const _COCKTAIL_QUEUE_DISPLAY_ENTRY := preload("res://bar/cocktail_queue_display_entry.tscn")

var _entries: Array[CocktailQueueDisplayEntry] = []

func update_queue(cocktail_queue: Array[Cocktail]):
	var _entries_max_index = _entries.size() - 1
	for index in range(cocktail_queue.size()):
		var cocktail = cocktail_queue[index]
		if _entries_max_index < index:
			add_entry(cocktail)
		else:
			_entries[index].cocktail = cocktail
	 
	if cocktail_queue.size() < _entries.size():
		for index in range(cocktail_queue.size(), _entries.size()):
			_entries.pop_at(index).queue_free()

func add_entry(cocktail: Cocktail) -> void:
	var entry = _COCKTAIL_QUEUE_DISPLAY_ENTRY.instantiate()
	entry.cocktail = cocktail
	
	_entries.append(entry)
	add_child(entry)
