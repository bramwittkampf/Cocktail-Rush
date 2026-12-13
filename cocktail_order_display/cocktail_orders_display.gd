class_name CocktailOrdersDisplay
extends HBoxContainer

signal order_selected(index: int)

const _COCKTAIL_ORDER_DISPLAY := preload("res://cocktail_order_display/cocktail_order_display.tscn")

var _order_displays: Array[CocktailOrderDisplay] = []

func update_orders(orders: Array[Cocktail]):
	var _entries_max_index = _order_displays.size() - 1
	for index in range(orders.size()):
		var order = orders[index]
		if _entries_max_index < index:
			add_order(index, order)
		else:
			_order_displays[index].cocktail = order
	 
	if orders.size() < _order_displays.size():
		for index in range(orders.size(), _order_displays.size()):
			print("freeeing")
			_order_displays.pop_at(index).queue_free()

func add_order(index: int, cocktail: Cocktail) -> void:
	var order_display = _COCKTAIL_ORDER_DISPLAY.instantiate()
	order_display.cocktail = cocktail
	
	_order_displays.append(order_display)
	order_display.selected.connect(func(): order_selected.emit(index))
	add_child(order_display)
