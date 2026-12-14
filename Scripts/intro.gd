extends Control
# Cinemática inicial: usa intro.ogv si existe; si no, muestra el diálogo.

const VIDEO := "res://Assets/videos/intro.ogv"
# Cambia esto por la escena que hoy abre tu botón Play.
@export_file("*.tscn") var primera_escena := "res://Scenes/casa_interior_cantuña.tscn"

func _ready() -> void:
	add_to_group("sin_inventario")
	if GameState.has_method("reiniciar"):
		GameState.reiniciar()  # partida nueva, reloj en cero
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	if ResourceLoader.exists(VIDEO):
		var video := VideoStreamPlayer.new()
		video.expand = true
		video.stream = load(VIDEO)
		add_child(video)
		video.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		video.finished.connect(_empezar)
		video.play()
	else:
		Dialogo.terminado.connect(_empezar, CONNECT_ONE_SHOT)
		Dialogo.mostrar("Quito, 1535", [
			"Cantuña: ¿Quién estará tocando a estas horas de la mañana?",
			"Manuel: ¿Eres tú el que se hace llamar Cantuña?",
			"Cantuña: En efecto, ¿quién pregunta?",
			"José: Somos los franciscanos a cargo de la Iglesia de San Francisco.",
			"Manuel: Debes terminar el atrio. Si en una semana no está listo, irás a los calabozos.",
			"Pasaron los días... Hoy es el último y el atrio sigue sin terminar."
		])

func _empezar() -> void:
	get_tree().change_scene_to_file(primera_escena)
