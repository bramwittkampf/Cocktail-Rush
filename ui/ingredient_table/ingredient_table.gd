class_name IngredientTable
extends GridContainer

const _INGREDIENT_TABLE_ITEM := preload("res://ui/ingredient_table/ingredient_table_entry.tscn")

var _table_entries: Array[IngredientTableEntry] = []

func add_ingredient(ingredient: Ingredient) -> void:
	_table_entries.append(_add_entry(ingredient))

func get_ingredients() -> Array[Ingredient]:
	var ingredients: Array[Ingredient] = []
	for table_entry in _table_entries:
		ingredients.append(table_entry.ingredient)
	return ingredients

func get_selected_ingredients() -> Array[Ingredient]:
	var selected_ingredients: Array[Ingredient] = []
	for table_entry in _table_entries:
		if table_entry.selected:
			selected_ingredients.append(table_entry.ingredient)
	return selected_ingredients

func _add_entry(ingredient: Ingredient) -> IngredientTableEntry:
	var item: IngredientTableEntry = _INGREDIENT_TABLE_ITEM.instantiate()
	item.ingredient = ingredient
	add_child(item)
	return item
