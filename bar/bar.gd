extends Node2D

const _COCKTAIL_POOL_EXPANSION_INGREDIENT_AMOUNT_ORDER: Array[int] = [2,2,3,3,4]

var _cocktail_pool: Array[Cocktail]
var _cocktail_orders: Array[Cocktail]
var _cocktail_order_amount: int

@onready var _ingredient_table := %IngredientTable
@onready var _cocktail_orders_display := %CocktailOrdersDisplay
@onready var _submit_button := %SubmitButton

func _ready():
	_submit_button.pressed.connect(func(): _sumbit_cocktail(Cocktail.get_cocktail_from_ingredients(_ingredient_table.get_selected_ingredients())))
	
	_expand_cocktail_pool()
	_expand_cocktail_pool()
	_expand_cocktail_pool()
	_expand_cocktail_pool()
	_expand_cocktail_pool()
	_cocktail_order_amount = 5
	_populate_cocktail_orders()
	_cocktail_orders_display.update_orders(_cocktail_orders)

func _sumbit_cocktail(cocktail: Cocktail):
	if _cocktail_orders.is_empty(): return
	
	var index = _cocktail_orders.find(cocktail)
	if index != -1:
		_remove_cocktail_order(index)
		# give feedback to player
	else:
		# give feedback to player
		pass

func _expand_cocktail_pool() -> Cocktail:
	var ingredient_amount := _COCKTAIL_POOL_EXPANSION_INGREDIENT_AMOUNT_ORDER[_cocktail_pool.size()]
	var qualifying_cocktails := Cocktail.get_cocktails(ingredient_amount)
	var cocktail = qualifying_cocktails.pick_random()
	_add_cocktail_to_pool(cocktail)
	return cocktail

func _add_cocktail_to_pool(cocktail: Cocktail):
	_cocktail_pool.append(cocktail)
	
	var ingredient_table_ingredients: Array[Ingredient] = _ingredient_table.get_ingredients()
	for ingredient in cocktail.ingredients:
		if not ingredient_table_ingredients.has(ingredient):
			_ingredient_table.add_ingredient(ingredient)

func _remove_cocktail_order(index: int) -> void:
	_cocktail_orders.remove_at(index)
	_populate_cocktail_orders()
	_cocktail_orders_display.update_orders(_cocktail_orders)

func _populate_cocktail_orders():
	var missing_orders = _cocktail_order_amount - _cocktail_orders.size()
	if missing_orders <= 0: return
	for i in range(missing_orders):
		_cocktail_orders.append(_cocktail_pool.pick_random())
