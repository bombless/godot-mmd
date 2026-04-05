extends Camera3D

@export var drag_sensitivity := 0.01
@export var min_pitch := deg_to_rad(-80.0)
@export var max_pitch := deg_to_rad(80.0)
@export var transform_label_path: NodePath
@export var transform_panel_path: NodePath

var _dragging := false
var _yaw := 0.0
var _pitch := 0.0
var _transform_label: Label
var _transform_panel: CanvasItem


func _ready() -> void:
	_yaw = rotation.y
	_pitch = rotation.x
	_transform_label = get_node_or_null(transform_label_path) as Label
	_transform_panel = get_node_or_null(transform_panel_path) as CanvasItem
	_update_transform_label()


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_V:
		if _transform_panel != null:
			_transform_panel.visible = not _transform_panel.visible
		return

	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		_dragging = event.pressed
		return

	if event is InputEventMouseMotion and _dragging:
		_yaw -= event.relative.x * drag_sensitivity
		_pitch = clamp(_pitch - event.relative.y * drag_sensitivity, min_pitch, max_pitch)
		rotation = Vector3(_pitch, _yaw, 0.0)
		_update_transform_label()


func _update_transform_label() -> void:
	if _transform_label == null:
		return

	var b := transform.basis
	var o := transform.origin
	_transform_label.text = "Camera Transform3D(\n" \
		+ "  %s, %s, %s,\n" % [_fmt(b.x.x), _fmt(b.x.y), _fmt(b.x.z)] \
		+ "  %s, %s, %s,\n" % [_fmt(b.y.x), _fmt(b.y.y), _fmt(b.y.z)] \
		+ "  %s, %s, %s,\n" % [_fmt(b.z.x), _fmt(b.z.y), _fmt(b.z.z)] \
		+ "  %s, %s, %s\n" % [_fmt(o.x), _fmt(o.y), _fmt(o.z)] \
		+ ")"


func _fmt(value: float) -> String:
	return "%.6f" % value
