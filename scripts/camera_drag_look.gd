extends Camera3D

@export var drag_sensitivity := 0.01
@export var min_pitch := deg_to_rad(-80.0)
@export var max_pitch := deg_to_rad(80.0)

var _dragging := false
var _yaw := 0.0
var _pitch := 0.0


func _ready() -> void:
	_yaw = rotation.y
	_pitch = rotation.x


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		_dragging = event.pressed
		return

	if event is InputEventMouseMotion and _dragging:
		_yaw -= event.relative.x * drag_sensitivity
		_pitch = clamp(_pitch - event.relative.y * drag_sensitivity, min_pitch, max_pitch)
		rotation = Vector3(_pitch, _yaw, 0.0)
