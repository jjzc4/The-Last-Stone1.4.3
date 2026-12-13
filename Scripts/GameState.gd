extends Node

var tiene_ladrillo := false
var diablillos_completado := false

var entrada := ""

var escondite := ""
var piezas := 0
var tiene_agua := false

var tiempo_dia := 300.0  # 5 minutos
var reloj_activo := false
var pacto_visto := false

func _process(delta):
	if reloj_activo:
		tiempo_dia -= delta
		if tiempo_dia <= 0:
			ir_al_pacto()

func ir_al_pacto():
	reloj_activo = false
	pacto_visto = true
	get_tree().change_scene_to_file("res://Scenes/pacto.tscn")

func final_obtenido() -> String:
	if escondite == "caja":
		return "bueno"
	if piezas >= 3 and tiene_agua:
		return "secreto"
	return "malo"
	

func reiniciar():
	tiene_ladrillo = false
	diablillos_completado = false
	tiene_agua = false
	piezas = 0
	escondite = ""
	tiempo_dia = 300.0
	reloj_activo = false
	pacto_visto = false
