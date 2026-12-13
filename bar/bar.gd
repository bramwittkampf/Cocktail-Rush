class_name Bar
extends Node2D

const _ORDERS_AT_A_TIME: int = 3
const LOW_TIME_THRESHOLD: float = 5.0

const _ORDERS_PER_DAY: Array[int] =                                  [1,    3,    6,    6,    15,   20,   20,   20,   20,   20  ]
const _SECONDS_FOR_ORDER: Array[float] =                             [30.0, 17.0, 15.0, 20.0, 13.0, 20.0, 15.0, 20.0, 25.0, 15.0]
const _COCKTAIL_POOL_EXPANSION_INGREDIENT_AMOUNT_ORDER: Array[int] = [2,    2,    -1,   3,    -1,   4,    -1,   3,    4,    -1  ]
const _MAX_DAYS: int = 10

var _cocktail_pool: Array[Cocktail] = []
var _orders: Array[Order] = [Order.new(), Order.new(), Order.new()]
var _day: int = 0
var _orders_fullfilled: int = 0

@onready var _ingredient_table := %IngredientTable
@onready var _cocktail_orders_display := %CocktailOrdersDisplay
@onready var _cocktail_introduction_screen := %CocktailIntroductionScreen
@onready var _mistake_sound := %MistakeSound
@onready var _drinking_sound := %DrinkingSound
@onready var _timers := %Timers
@onready var _game_over_graffiti := %GameOverGraffiti
@onready var _you_win_graffiti := %YouWinGraffiti
@onready var _darkness_overlay := %DarknessOverlay
@onready var _low_time_sound := %LowTimeSound

func _ready():
	_cocktail_orders_display.order_selected.connect(_order_selected)
	for order in _orders:
		_timers.add_child(order.timer)
		order.timer.timeout.connect(func(): 
			_game_over()
		)
	
	start_day()

func _process(delta: float) -> void:
	var is_time_low := false
	for order in _orders:
		var timer = order.timer
		if not timer.is_stopped():
			if timer.time_left < LOW_TIME_THRESHOLD:
				is_time_low = true
				break
	if not _low_time_sound.playing and is_time_low:
		_low_time_sound.play()
	elif _low_time_sound.playing and not is_time_low:
		_low_time_sound.stop()

func start_day() -> void:
	if _day >= _MAX_DAYS:
		_win()
		return
	
	if _COCKTAIL_POOL_EXPANSION_INGREDIENT_AMOUNT_ORDER[_day] != -1:
		await _introduce_cocktail(_expand_cocktail_pool())
	_orders_fullfilled = 0
	
	if _day == 0:
		# tutorial day
		_refresh_order(_orders[1])
		_cocktail_orders_display.update_orders(_orders)
	else:
		# normal day
		for order in _orders:
			_refresh_order(order)
		_cocktail_orders_display.update_orders(_orders)

func _refresh_order(order: Order):
	order.cocktail = _cocktail_pool.pick_random()
	order.timer.start(_SECONDS_FOR_ORDER[_day])

func _order_selected(order: Order) -> void:
	if _arrays_have_same_content(order.cocktail.ingredients, _ingredient_table.get_selected_ingredients()):
		_drinking_sound.play()
		_fullfill_order(order)
	else:
		_mistake_sound.play()
	_ingredient_table.unselect_all()

func _fullfill_order(order: Order) -> void:
	order.timer.stop()
	_orders_fullfilled += 1
	if _orders_fullfilled >= _ORDERS_PER_DAY[_day]:
		_day += 1
		start_day()
	else:
		if not _orders_fullfilled + _ORDERS_AT_A_TIME > _ORDERS_PER_DAY[_day]:
			_refresh_order(order)
		else:
			order.cocktail = null
		_cocktail_orders_display.update_orders(_orders)
	# give feedback to player

func _expand_cocktail_pool() -> Cocktail:
	var ingredient_amount := _COCKTAIL_POOL_EXPANSION_INGREDIENT_AMOUNT_ORDER[_day]
	if ingredient_amount == -1: return
	var cocktails := Cocktail.get_cocktails(ingredient_amount)
	var qualifying_cocktails: Array[Cocktail] = []
	for cocktail in cocktails:
		if not _cocktail_pool.has(cocktail):
			qualifying_cocktails.append(cocktail)
	
	if qualifying_cocktails.size() == 0:
		push_error("no qualifying cocktails to expand pool")
		return null
	var cocktail = qualifying_cocktails.pick_random()
	_add_cocktail_to_pool(cocktail)
	return cocktail

func _add_cocktail_to_pool(cocktail: Cocktail):
	_cocktail_pool.append(cocktail)
	
	var ingredient_table_ingredients: Array[Ingredient] = _ingredient_table.get_ingredients()
	var all_ingredients := Ingredient.get_ingredients()
	for ingredient in cocktail.ingredients:
		if not ingredient_table_ingredients.has(ingredient):
			_ingredient_table.set_entry_ingredient(all_ingredients.find(ingredient), ingredient)

func _introduce_cocktail(cocktail: Cocktail) -> void:
	_cocktail_introduction_screen.cocktail = cocktail
	_cocktail_introduction_screen.visible = true
	await _cocktail_introduction_screen.closed

func _win() -> void:
	_you_win_graffiti.visible = true
	_game_end()

func _game_over() -> void:
	_game_over_graffiti.visible = true
	_game_end()

func _game_end():
	for order in _orders:
		order.timer.stop()
	_ingredient_table.visible = false
	_cocktail_orders_display.visible = false
	_darkness_overlay.visible = true

func _arrays_have_same_content(a1, a2):
	if a1.size() != a2.size(): return false
	for item in a1:
		if !a2.has(item): return false
		if a1.count(item) != a2.count(item): return false
	return true
