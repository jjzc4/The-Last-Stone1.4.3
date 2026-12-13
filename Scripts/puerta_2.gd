extends Area2D

@export var next_scene_path: String = ""
@export var entrada: String = ""  # Marker2D donde aparecerá

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Jugador" or body.name == "cantuñabig":
		change_scene.call_deferred()

func change_scene():
	var destino := next_scene_path
	if GameState.pacto_visto and destino.ends_with("aldea_principal.tscn"):
		destino = "res://Scenes/noche.tscn"  # no regresar al día
	GameState.entrada = entrada
	get_tree().change_scene_to_file(destino)
