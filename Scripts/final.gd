extends Control

@export var video_bueno: VideoStream
@export var video_malo: VideoStream

var terminado := false

func _ready() -> void:
	if GameState.final_obtenido() == "secreto":
		get_tree().change_scene_to_file.call_deferred("res://Scenes/secreto.tscn")
		return
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	$Video.expand = true
	$Video.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	$Texto.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	$Texto.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	$Texto.vertical_alignment = VERTICAL_ALIGNMENT_BOTTOM

	var gano: bool = GameState.final_obtenido() == "bueno"
	$Texto.text = "¡Cantuña salvó su alma!" if gano else "El Diablo se llevó su alma."
	$Texto.hide()
	$Video.stream = video_bueno if gano else video_malo
	$Video.finished.connect(_al_terminar)
	$Video.play()

	# Si el video no arranca, se sigue de largo en vez de quedarse trabado.
	await get_tree().create_timer(1.0).timeout
	if not terminado and not $Video.is_playing():
		print("No se pudo reproducir el video del final")
		_al_terminar()

func _al_terminar() -> void:
	if terminado:
		return
	terminado = true
	$Texto.show()
	await get_tree().create_timer(3.0).timeout
	get_tree().change_scene_to_file("res://Scenes/creditos.tscn")
