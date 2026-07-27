extends PanelContainer

const INTRO_DURATION := 0.35
const INTRO_OFFSET := -20.0

@onready var population_value: Label = %PopulationChip.get_node("MarginContainer/HBoxContainer/PopulationValue")
@onready var food_value: Label = %FoodChip.get_node("MarginContainer/HBoxContainer/FoodValue")
@onready var wood_value: Label = %WoodChip.get_node("MarginContainer/HBoxContainer/WoodValue")
@onready var stone_value: Label = %StoneChip.get_node("MarginContainer/HBoxContainer/StoneValue")
@onready var gold_value: Label = %GoldChip.get_node("MarginContainer/HBoxContainer/GoldValue")
@onready var army_value: Label = %ArmyChip.get_node("MarginContainer/HBoxContainer/ArmyValue")

var _start_position: Vector2


func _ready() -> void:
	_play_intro()


func _play_intro() -> void:
	_start_position = position

	modulate.a = 0.0
	position.y += INTRO_OFFSET

	var tween := create_tween()
	tween.set_trans(Tween.TRANS_CUBIC)
	tween.set_ease(Tween.EASE_OUT)

	tween.parallel().tween_property(self, "modulate:a", 1.0, INTRO_DURATION)
	tween.parallel().tween_property(self, "position", _start_position, INTRO_DURATION)


func set_population(value: int) -> void:
	population_value.text = str(value)


func set_food(value: int) -> void:
	food_value.text = str(value)


func set_wood(value: int) -> void:
	wood_value.text = str(value)


func set_stone(value: int) -> void:
	stone_value.text = str(value)


func set_gold(value: int) -> void:
	gold_value.text = str(value)


func set_army(value: int) -> void:
	army_value.text = str(value)
	
