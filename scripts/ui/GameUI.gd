extends CanvasLayer

@onready var title_label: Label = $SelectedLocationPanel/Background/MarginContainer/VBoxContainer/TitleLabel
@onready var population_label: Label = $SelectedLocationPanel/Background/MarginContainer/VBoxContainer/PopulationLabel
@onready var soldier_label: Label = $SelectedLocationPanel/Background/MarginContainer/VBoxContainer/SoldierLabel
@onready var food_label: Label = $SelectedLocationPanel/Background/MarginContainer/VBoxContainer/FoodLabel
@onready var gold_label: Label = $SelectedLocationPanel/Background/MarginContainer/VBoxContainer/GoldLabel
@onready var loyalty_label: Label = $SelectedLocationPanel/Background/MarginContainer/VBoxContainer/LoyaltyLabel


func _ready() -> void:
	title_label.text = "Konum Seçilmedi"
	population_label.text = "Nüfus: -"
	soldier_label.text = "Asker: -"
	food_label.text = "Erzak: -"
	gold_label.text = "Altın: -"
	loyalty_label.text = "Sadakat: -"

	SelectionManager.location_selected.connect(_on_location_selected)


func _on_location_selected(location: Area2D) -> void:

	if location.data == null:
		return

	title_label.text = location.data.location_name
	population_label.text = "Nüfus: %d" % location.data.population
	soldier_label.text = "Asker: %d" % location.data.soldiers
	food_label.text = "Erzak: %d" % location.data.food
	gold_label.text = "Altın: %d" % location.data.gold
	loyalty_label.text = "Sadakat: %d" % location.data.loyalty