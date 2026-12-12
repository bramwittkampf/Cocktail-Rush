class_name Cocktail extends Item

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

static func get_cocktail_from_ingredients(ingredients: Array[Ingredient]) -> Cocktail:
	var cocktails := get_cocktails(ingredients.size())
	var matching_cocktail: Cocktail = null
	
	for cocktail in cocktails:
		if _do_ingredients_match(ingredients, cocktail.ingredients):
			matching_cocktail = cocktail
			break
	return matching_cocktail

static func _do_ingredients_match(a: Array[Ingredient], b: Array[Ingredient]):
	var copy_a = a.duplicate()
	var copy_b = b.duplicate()
	copy_a.sort()
	copy_b.sort()
	return a == b
