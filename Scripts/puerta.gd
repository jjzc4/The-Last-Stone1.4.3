extends Area2D

@export var next_scene_path: String = ""

func _process(delta: float) -> void:
	pass

func _on_body_entered(body: Node2D) -> void:
	print("Entro")
	if body.name == "Jugador" or body.name == "cantuñabig":
		change_scene()
		
func change_scene():
	get_tree().change_scene_to_file(next_scene_path)
	
