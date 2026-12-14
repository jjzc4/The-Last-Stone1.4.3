extends CanvasLayer
# Muestra el tiempo del día y de la noche. Se agrega como Autoload "Reloj".

const NOCHE := 180.0  # 3 minutos
# Escenas donde no se muestra ni corre el tiempo.
const SIN_RELOJ := ["MENU.tscn", "opciones.tscn", "intro.tscn", "pacto.tscn", "final.tscn", "creditos.tscn", "secreto.tscn"]

var tiempo_noche := NOCHE
var label: Label

func _ready() -> void:
	layer = 90
	var pantalla := get_viewport().get_visible_rect().size
	label = Label.new()
	label.add_theme_font_size_override("font_size", int(pantalla.y / 22.0))
	label.add_theme_color_override("font_outline_color", Color("#1A1625"))
	label.add_theme_constant_override("outline_size", int(pantalla.y / 80.0))
	label.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	label.position = Vector2(pantalla.x - 320, 16)
	label.size = Vector2(296, 40)
	label.hide()
	add_child(label)

# Con un diálogo abierto el juego está en pausa, así que esto se detiene solo.
func _process(delta: float) -> void:
	if not GameState.pacto_visto:
		tiempo_noche = NOCHE

	var escena := get_tree().current_scene
	if escena == null or escena.scene_file_path.get_file() in SIN_RELOJ:
		label.hide()
		if escena != null and escena.scene_file_path.get_file() == "MENU.tscn":
			GameState.reloj_activo = false
		return

	if GameState.pacto_visto:
		tiempo_noche = maxf(tiempo_noche - delta, 0.0)
		_mostrar("Noche", tiempo_noche)
		if tiempo_noche == 0.0:
			_amanecer()
	else:
		GameState.reloj_activo = true  # GameState descuenta el día
		_mostrar("Día", GameState.tiempo_dia)

func _mostrar(nombre: String, segundos: float) -> void:
	var total := int(ceil(maxf(segundos, 0.0)))
	label.text = "%s  %d:%02d" % [nombre, total / 60, total % 60]
	var color := Color("#FF3B30") if total <= 30 else Color("#FFC857")
	label.add_theme_color_override("font_color", color)
	label.show()

# Se acabó la noche sin esconder el ladrillo: final malo.
func _amanecer() -> void:
	label.hide()
	GameState.escondite = ""
	GameState.tiene_ladrillo = false
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Scenes/final.tscn")
