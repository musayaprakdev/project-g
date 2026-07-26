extends Area2D

@export var data: LocationData

@onready var selection_ring: Polygon2D = $SelectionRing

var selected := false


func _ready() -> void:
	input_pickable = true
	selection_ring.visible = false

	if data != null:
		$Label.text = data.location_name


func _input_event(
	_viewport: Viewport,
	event: InputEvent,
	_shape_idx: int
) -> void:

	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:

			selected = !selected
			selection_ring.visible = selected

			if data != null:
				print("Seçildi:", data.location_name)