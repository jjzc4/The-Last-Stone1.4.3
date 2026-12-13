extends Control

#Boton de jugar
func _on_play_pressed() -> void:
	GameState.reiniciar()
	get_tree().change_scene_to_file("res://Scenes/casa_interior_cantuña.tscn")

#Boton de configuraciones
func _on_options_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/opciones.tscn")

#Boton de salir
func _on_quit_pressed() -> void:
	get_tree().quit()
