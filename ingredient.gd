class_name Ingredient extends Item

static func do_ingredients_match(a: Array[Ingredient], b: Array[Ingredient]):
	var copy_a = a.duplicate()
	var copy_b = b.duplicate()
	copy_a.sort()
	copy_b.sort()
	return copy_a == copy_b
