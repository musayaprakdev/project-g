class_name UIAnimator
extends RefCounted

static func scale_to(node: Control, target: Vector2, duration: float = 0.12) -> void:
	var tween := node.create_tween()
	tween.set_trans(Tween.TRANS_CUBIC)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(node, "scale", target, duration)