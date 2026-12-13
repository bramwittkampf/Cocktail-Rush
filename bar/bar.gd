extends Node2D

const _COCKTAIL_POOL_EXPANSION_INGREDIENT_AMOUNT_ORDER: Array[int] = [2,2,3]

var _cocktail_pool: Array[Cocktail]
var _cocktail_orders: Array[Cocktail]
var _cocktail_order_amount: int

@onready var _ingredient_table := %IngredientTable
@onready var _cocktail_orders_display := %CocktailOrdersDisplay
@onready var _cocktail_introduction_screen := %CocktailIntroductionScreen

func _ready():
	_cocktail_orders_display.order_selected.connect(_fullfil_order)
	
	await _introduce_cocktail(_expand_cocktail_pool())
	
	_cocktail_order_amount = 3
	_populate_cocktail_orders()
	_cocktail_orders_display.update_orders(_cocktail_orders)

func _fullfil_order(index: int):
	if _cocktail_orders.size()-1 < index: return
	
	var order = _cocktail_orders[index]
	if Ingredient.do_ingredients_match(order.ingredients, _ingredient_table.get_selected_ingredients()):
		_cocktail_orders[index] = _cocktail_pool.pick_random()
		_cocktail_orders_display.update_orders(_cocktail_orders)
		# give feedback to player
	else:
		pass # give feedback to player

func _expand_cocktail_pool() -> Cocktail:
	var ingredient_amount := _COCKTAIL_POOL_EXPANSION_INGREDIENT_AMOUNT_ORDER[_cocktail_pool.size()]
	var cocktails := Cocktail.get_cocktails(ingredient_amount)
	var qualifying_cocktails: Array[Cocktail] = []
	for cocktail in cocktails:
		if not _cocktail_pool.has(cocktail):
			qualifying_cocktails.append(cocktail)
	
	if qualifying_cocktails.size() == 0:
		push_error("no qualifying cocktails to expand pool")
		return null
	var cocktail = qualifying_cocktails.pick_random() # fix cocktails already in pool being picked
	_add_cocktail_to_pool(cocktail)
	return cocktail

func _add_cocktail_to_pool(cocktail: Cocktail):
	_cocktail_pool.append(cocktail)
	
	var ingredient_table_ingredients: Array[Ingredient] = _ingredient_table.get_ingredients()
	for ingredient in cocktail.ingredients:
		if not ingredient_table_ingredients.has(ingredient):
			_ingredient_table.add_ingredient(ingredient)

func _populate_cocktail_orders():
	var missing_orders = _cocktail_order_amount - _cocktail_orders.size()
	if missing_orders <= 0: return
	for i in range(missing_orders):
		_cocktail_orders.append(_cocktail_pool.pick_random())

func _introduce_cocktail(cocktail: Cocktail) -> void:
	_cocktail_introduction_screen.cocktail = cocktail
	_cocktail_introduction_screen.visible = true
	await _cocktail_introduction_screen.closed
