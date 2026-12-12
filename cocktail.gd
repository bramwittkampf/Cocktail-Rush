class_name Cocktail extends Resource

@export var name: String
@export_file var image_path: String
@export var ingredients: Array[Ingredient]

const PATH := "res://assets/cocktails/definitions/"

static func get_cocktails(ingredient_amount:=-1) -> Array[Cocktail]:
	var entries := ResourceLoader.list_directory(PATH)
	var cocktails: Array[Cocktail] = []
	for entry in entries:
		if entry.get_extension() == "tres":
			var resource = load(PATH.path_join(entry))
			if resource is Cocktail:
				if resource.ingredients.size() == ingredient_amount or ingredient_amount == -1:
					cocktails.append(resource)
	return cocktails
