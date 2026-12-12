class_name IngredientTable
extends GridContainer

const _INGREDIENT_TABLE_ITEM := preload("res://ui/ingredient_table/ingredient_table_item.tscn")

signal ingredient_selected(ingredient: Ingredient)

var _ingredients: Array[Ingredient] = []

func add_ingredient(ingredient: Ingredient) -> void:
	_add_item(ingredient)
	_ingredients.append(ingredient)

func get_ingredients() -> Array[Ingredient]:
	return _ingredients

func _add_item(ingredient: Ingredient) -> void:
	var item: IngredientTableItem = _INGREDIENT_TABLE_ITEM.instantiate()
	item.ingredient = ingredient
	item.selected.connect(func(): ingredient_selected.emit(ingredient))
	add_child(item)
