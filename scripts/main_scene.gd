extends Node3D

@onready var _paimeng: Node = $paimeng


func _ready() -> void:
	var player := _find_animation_player(_paimeng)
	if player == null:
		return

	var animation_name := StringName("motion_bone")
	if not player.has_animation(animation_name):
		return

	var animation := player.get_animation(animation_name)
	if animation != null:
		animation.loop_mode = Animation.LOOP_LINEAR

	player.play(animation_name)


func _find_animation_player(node: Node) -> AnimationPlayer:
	if node is AnimationPlayer:
		return node as AnimationPlayer

	for child in node.get_children():
		var player := _find_animation_player(child)
		if player != null:
			return player

	return null
