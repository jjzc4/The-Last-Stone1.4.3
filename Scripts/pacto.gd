extends Control

func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	$Video.expand = true
	$Video.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	$Video.finished.connect(_ir_a_la_noche)
	$Video.play()

func _ir_a_la_noche():
	get_tree().change_scene_to_file("res://Scenes/noche.tscn")
