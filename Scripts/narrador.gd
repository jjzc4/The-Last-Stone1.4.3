extends Node
# Frases e instrucciones automáticas. Autoload "Narrador".

const MINIJUEGO := "minijuegodiablillos.tscn"
const SIN_FRASES := ["MENU.tscn", "intro.tscn", "pacto.tscn", "final.tscn", "creditos.tscn"]

var dijo_pacto := false
var dijo_ladrillo := false
var minijuego_avisado := 0

func _process(_delta: float) -> void:
	if not GameState.pacto_visto:
		dijo_pacto = false
	if not GameState.tiene_ladrillo:
		dijo_ladrillo = false

	var escena := get_tree().current_scene
	if escena == null or Dialogo.activo:
		return
	var archivo := escena.scene_file_path.get_file()

	if archivo == MINIJUEGO:  # instrucción cada vez que se entra
		if minijuego_avisado != escena.get_instance_id():
			minijuego_avisado = escena.get_instance_id()
			Dialogo.mostrar("Instrucción", ["Derrota a todos los diablillos rápido."])
		return
	if archivo in SIN_FRASES:
		return

	if archivo == "noche.tscn" and GameState.pacto_visto and not dijo_pacto:
		dijo_pacto = true
		Dialogo.mostrar("Cantuña", ["Tengo que encontrar una manera de salvarme antes de que se acabe el tiempo."])
	elif GameState.tiene_ladrillo and not dijo_ladrillo:
		dijo_ladrillo = true
		Dialogo.mostrar("Cantuña", ["He conseguido un ladrillo, debería de esconderlo en algún lado pronto."])
