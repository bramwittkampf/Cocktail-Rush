class_name CocktailOrdersDisplay
extends HBoxContainer

const _COCKTAIL_ORDER_DISPLAY := preload("res://bar/cocktail_order_display.tscn")

var _order_displays: Array[CocktailOrderDisplay] = []

func update_orders(orders: Array[Cocktail]):
	var _entries_max_index = _order_displays.size() - 1
	for index in range(orders.size()):
		var order = orders[index]
		if _entries_max_index < index:
			add_order(order)
		else:
			_order_displays[index].cocktail = order
	 
	if orders.size() < _order_displays.size():
		for index in range(orders.size(), _order_displays.size()):
			_order_displays.pop_at(index).queue_free()

func add_order(cocktail: Cocktail) -> void:
	var order_display = _COCKTAIL_ORDER_DISPLAY.instantiate()
	order_display.cocktail = cocktail
	
	_order_displays.append(order_display)
	add_child(order_display)
