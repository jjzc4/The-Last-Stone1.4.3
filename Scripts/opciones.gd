extends Control


func _on_volume_pressed() -> void:
	pass 


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/MENU.tscn")
