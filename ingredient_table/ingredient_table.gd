class_name IngredientTable
extends GridContainer

const _INGREDIENT_TABLE_ITEM := preload("res://ingredient_table/ingredient_table_entry.tscn")

var _table_entries: Array[IngredientTableEntry] = []

func set_entry_ingredient(index: int, ingredient: Ingredient) -> void:
	var entry := _table_entries[index]
	entry.ingredient = ingredient

func _ready():
	for i in range(14):
		_add_entry()

func _add_entry() -> void:
	var entry: IngredientTableEntry = _INGREDIENT_TABLE_ITEM.instantiate()
	if _table_entries.size() < columns:
		entry.z_index = 3
	add_child(entry)
	_table_entries.append(entry)

func get_ingredients() -> Array[Ingredient]:
	var ingredients: Array[Ingredient] = []
	for table_entry in _table_entries:
		if table_entry.ingredient != null:
			ingredients.append(table_entry.ingredient)
	return ingredients

func get_selected_ingredients() -> Array[Ingredient]:
	var selected_ingredients: Array[Ingredient] = []
	for table_entry in _table_entries:
		if table_entry.selected and table_entry.ingredient != null:
			selected_ingredients.append(table_entry.ingredient)
	return selected_ingredients

func unselect_all() -> void:
	for entry in _table_entries:
		entry.selected = false
