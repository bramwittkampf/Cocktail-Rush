extends Node2D

const _COCKTAIL_POOL_EXPANSION_INGREDIENT_AMOUNT_ORDER: Array[int] = [2,3,3,4]

var _cocktail_pool: Array[Cocktail]

@onready var _ingredient_table := %IngredientTable

func _ready():
	_expand_cocktail_pool()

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
