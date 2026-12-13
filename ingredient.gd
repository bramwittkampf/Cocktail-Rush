class_name Ingredient extends Item

const PATH := "res://assets/ingredients/definitions/"

static func get_ingredients() -> Array[Ingredient]:
	var entries := ResourceLoader.list_directory(PATH)
	var ingredients: Array[Ingredient] = []
	for entry in entries:
		if entry.get_extension() == "tres":
			var resource = load(PATH.path_join(entry))
			if resource is Ingredient:
				ingredients.append(resource)
	return ingredients
