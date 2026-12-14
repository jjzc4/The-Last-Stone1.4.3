extends Control
# Cinemática inicial: usa intro.ogv si existe; si no, muestra el diálogo.

@export var VIDEO1: VideoStream

const VIDEO := "hi"
# Cambia esto por la escena que hoy abre tu botón Play.
@export_file("*.tscn") var primera_escena := "res://Scenes/casa_interior_cantuña.tscn"

func _ready() -> void:
	add_to_group("sin_inventario")
	if GameState.has_method("reiniciar"):
		GameState.reiniciar()  # partida nueva, reloj en cero
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	$Video.expand = true
	$Video.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	$Video.stream = VIDEO1
	$Video.finished.connect(_empezar)
	$Video.play()
	

func _empezar() -> void:
	get_tree().change_scene_to_file(primera_escena)
