extends Camera2D

@export var move_speed: float = 600.0
@export var zoom_speed: float = 0.1
@export var min_zoom: float = 0.5
@export var max_zoom: float = 2.0

var is_dragging: bool = false


func _ready() -> void:
	pass


func _process(delta: float) -> void:
	var direction: Vector2 = Vector2.ZERO

	if Input.is_action_pressed("ui_right") or Input.is_key_pressed(KEY_D):
		direction.x += 1

	if Input.is_action_pressed("ui_left") or Input.is_key_pressed(KEY_A):
		direction.x -= 1

	if Input.is_action_pressed("ui_up") or Input.is_key_pressed(KEY_W):
		direction.y -= 1

	if Input.is_action_pressed("ui_down") or Input.is_key_pressed(KEY_S):
		direction.y += 1

	position += direction.normalized() * move_speed * delta


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:

		if event.button_index == MOUSE_BUTTON_MIDDLE:
			is_dragging = event.pressed

		if event.pressed:

			if event.button_index == MOUSE_BUTTON_WHEEL_UP:
				var z := zoom.x - zoom_speed
				z = clamp(z, min_zoom, max_zoom)
				zoom = Vector2(z, z)

			elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
				var z := zoom.x + zoom_speed
				z = clamp(z, min_zoom, max_zoom)
				zoom = Vector2(z, z)

	if event is InputEventMouseMotion and is_dragging:
		position -= event.relative / zoom