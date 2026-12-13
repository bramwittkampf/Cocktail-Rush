class_name OrdersDisplay
extends HBoxContainer

signal order_selected(order: Order)

const _COCKTAIL_ORDER_DISPLAY := preload("res://order/order_display.tscn")

var _order_displays: Array[OrderDisplay] = []

func update_orders(orders: Array[Order]):
	var _entries_max_index = _order_displays.size() - 1
	for index in range(orders.size()):
		var order = orders[index]
		if _entries_max_index < index:
			add_order(order)
		else:
			_order_displays[index].order = order
	 
	if orders.size() < _order_displays.size():
		for index in range(orders.size(), _order_displays.size()):
			_order_displays.pop_at(index).queue_free()

func add_order(order: Order) -> void:
	var order_display = _COCKTAIL_ORDER_DISPLAY.instantiate()
	order_display.order = order
	
	_order_displays.append(order_display)
	order_display.selected.connect(func(): order_selected.emit(order))
	add_child(order_display)
