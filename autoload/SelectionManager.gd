extends Node

signal location_selected(location)

var selected_location: Area2D = null


func select_location(location: Area2D) -> void:

	if selected_location != null:
		selected_location.selected = false
		selected_location.selection_ring.visible = false

	selected_location = location

	selected_location.selected = true
	selected_location.selection_ring.visible = true

	location_selected.emit(location)