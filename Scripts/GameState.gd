extends Node

var tiene_ladrillo := false

var diablillos_completado := false

var escondite := ""
var piezas := 0
var tiene_agua := false

func final_obtenido() -> String:
	if escondite == "caja":
		return "bueno"
	if piezas >= 3 and tiene_agua:
		return "secreto"
	return "malo"
