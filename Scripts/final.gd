extends Control

func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	$Video.expand = true
	$Video.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	$Texto.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	$Texto.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	$Texto.vertical_alignment = VERTICAL_ALIGNMENT_BOTTOM

	var resultado: String = GameState.final_obtenido()
	if resultado != "bueno":
		resultado = "malo"
	$Texto.text = "¡Cantuña salvó su alma!" if resultado == "bueno" else "El Diablo se llevó su alma."
	$Texto.hide()
	$Video.stream = load("res://Assets/videos/final_%s.ogv" % resultado)
	$Video.finished.connect(_al_terminar)
	$Video.play()

func _al_terminar() -> void:
	$Texto.show()
	await get_tree().create_timer(3.0).timeout
	get_tree().change_scene_to_file("res://Scenes/creditos.tscn")
