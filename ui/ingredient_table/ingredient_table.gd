class_name IngredientTable
extends GridContainer

const _INGREDIENT_TABLE_ITEM := preload("res://ui/ingredient_table/ingredient_table_item.tscn")

var _table_items: Array[IngredientTableItem] = []

func add_ingredient(ingredient: Ingredient) -> void:
	_table_items.append(_add_item(ingredient))

func get_ingredients() -> Array[Ingredient]:
	var ingredients: Array[Ingredient] = []
	for table_item in _table_items:
		ingredients.append(table_item.ingredient)
	return ingredients

func get_selected_ingredients() -> Array[Ingredient]:
	var selected_ingredients: Array[Ingredient] = []
	for table_item in _table_items:
		if table_item.selected:
			selected_ingredients.append(table_item.ingredient)
	return selected_ingredients

func _add_item(ingredient: Ingredient) -> IngredientTableItem:
	var item: IngredientTableItem = _INGREDIENT_TABLE_ITEM.instantiate()
	item.ingredient = ingredient
	add_child(item)
	return item
