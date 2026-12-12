extends Node2D

const _COCKTAIL_POOL_EXPANSION_INGREDIENT_AMOUNT_ORDER: Array[int] = [2,3]

var _cocktail_pool: Array[Cocktail]
var _cocktail_queue: Array[Cocktail]
var _cocktail_queue_size: int
var _current_ingredient: int = 0

@onready var _ingredient_table := %IngredientTable
@onready var _cocktail_queue_display := %CocktailQueueDisplay

func _ready():
	_ingredient_table.ingredient_selected.connect(_sumbit_ingredient)
	
	_expand_cocktail_pool()
	_expand_cocktail_pool()
	_cocktail_queue_size = 5
	_fill_cocktail_queue()
	_cocktail_queue_display.update_queue(_cocktail_queue)

func _sumbit_ingredient(ingredient: Ingredient):
	if _cocktail_queue.is_empty(): return
	
	var current_cocktail = _cocktail_queue[0]
	var correct_ingredient = current_cocktail.ingredients[_current_ingredient]
	
	if correct_ingredient == ingredient:
		_current_ingredient += 1
		if _current_ingredient > current_cocktail.ingredients.size() - 1:
			_resolve_cocktail()
	else:
		pass # add failing mechanic here.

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

func _resolve_cocktail():
	_current_ingredient = 0
	_cocktail_queue.pop_front()
	_fill_cocktail_queue()
	_cocktail_queue_display.update_queue(_cocktail_queue)

func _fill_cocktail_queue():
	var missing_cocktail_amount = _cocktail_queue_size - _cocktail_queue.size()
	if missing_cocktail_amount <= 0: return
	for i in range(missing_cocktail_amount):
		_cocktail_queue.append(_cocktail_pool.pick_random())
