extends Control
# Final secreto: lanzar agua bendita al Diablo que se mueve de lado a lado.

# Opcional: arrastra tus dibujos en el Inspector. Si no, usa formas simples.
@export var fondo: Texture2D
@export var textura_diablo: Texture2D
@export var textura_cantuna: Texture2D

const ACIERTOS_PARA_GANAR := 3
const FRASCOS := 6

var pantalla: Vector2
var diablo: Node2D
var gota: Polygon2D
var marcador: Label
var jugando := false
var lanzando := false
var aciertos := 0
var frascos := FRASCOS
var tiempo := 0.0

func _ready() -> void:
	add_to_group("sin_inventario")
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	pantalla = get_viewport_rect().size
	_crear_fondo()
	_crear_diablo()
	_crear_cantuna()

	gota = _forma([Vector2(0, -18), Vector2(11, 4), Vector2(0, 14), Vector2(-11, 4)], Color("#4FC3F7"))
	add_child(gota)
	gota.hide()

	marcador = Label.new()
	marcador.position = Vector2(24, 16)
	marcador.add_theme_font_size_override("font_size", int(pantalla.y / 24.0))
	marcador.add_theme_color_override("font_color", Color("#FFC857"))
	add_child(marcador)
	_actualizar_marcador()

	Dialogo.terminado.connect(_empezar, CONNECT_ONE_SHOT)
	Dialogo.mostrar("Final secreto", [
		"Diablo: ¿Te crees muy astuto? El ladrillo ya está en su sitio. ¡Tu alma es mía!",
		"Cantuña se cuelga la cruz reconstruida y destapa el agua bendita.",
		"Lánzale el agua con ESPACIO o clic. Acierta 3 veces."
	])

func _forma(puntos: Array, color: Color) -> Polygon2D:
	var p := Polygon2D.new()
	p.polygon = PackedVector2Array(puntos)
	p.color = color
	return p

func _sprite(textura: Texture2D, alto: float) -> Sprite2D:
	var s := Sprite2D.new()
	s.texture = textura
	s.scale = Vector2.ONE * (alto / textura.get_height())
	s.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	return s

func _crear_fondo() -> void:
	if fondo:
		var imagen := TextureRect.new()
		imagen.texture = fondo
		imagen.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		imagen.size = pantalla
		imagen.mouse_filter = Control.MOUSE_FILTER_IGNORE
		add_child(imagen)
		return
	for datos in [[0.0, 0.75, "#120B2E"], [0.75, 0.25, "#3B3548"]]:
		var franja := ColorRect.new()
		franja.position = Vector2(0, pantalla.y * datos[0])
		franja.size = Vector2(pantalla.x, pantalla.y * datos[1])
		franja.color = Color(datos[2])
		franja.mouse_filter = Control.MOUSE_FILTER_IGNORE
		add_child(franja)

func _crear_diablo() -> void:
	diablo = Node2D.new()
	diablo.position = Vector2(pantalla.x / 2, pantalla.y * 0.3)
	add_child(diablo)
	if textura_diablo:
		diablo.add_child(_sprite(textura_diablo, pantalla.y * 0.36))
		return
	var silueta := [Vector2(-90, 90), Vector2(-75, 0), Vector2(-40, -35), Vector2(-85, -100),
		Vector2(-20, -55), Vector2(20, -55), Vector2(85, -100), Vector2(40, -35), Vector2(75, 0), Vector2(90, 90)]
	diablo.add_child(_forma(silueta, Color("#0A0610")))
	var borde := Line2D.new()
	borde.points = PackedVector2Array(silueta)
	borde.width = 4
	borde.default_color = Color("#FF7A1A")
	diablo.add_child(borde)
	for lado in [-1, 1]:
		diablo.add_child(_forma([Vector2(lado * 8, -10), Vector2(lado * 34, -22), Vector2(lado * 28, -4)], Color("#FF3B30")))

func _crear_cantuna() -> void:
	var cantuna := Node2D.new()
	cantuna.position = Vector2(pantalla.x / 2, pantalla.y * 0.84)
	add_child(cantuna)
	if textura_cantuna:
		cantuna.add_child(_sprite(textura_cantuna, pantalla.y * 0.24))
		return
	cantuna.add_child(_forma([Vector2(-30, 60), Vector2(-20, -10), Vector2(20, -10), Vector2(30, 60)], Color("#B3122B")))
	cantuna.add_child(_forma([Vector2(-34, 8), Vector2(0, -24), Vector2(34, 8)], Color("#F29E4C")))
	cantuna.add_child(_forma([Vector2(-32, -30), Vector2(-12, -52), Vector2(12, -52), Vector2(32, -30)], Color("#D9D3C7")))

func _empezar() -> void:
	jugando = true

func _actualizar_marcador() -> void:
	marcador.text = "Aciertos: %d/%d    Agua: %d" % [aciertos, ACIERTOS_PARA_GANAR, frascos]

func _unhandled_input(event: InputEvent) -> void:
	var espacio: bool = event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_SPACE
	var clic: bool = event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT
	if (espacio or clic) and jugando and not lanzando and frascos > 0:
		lanzando = true
		frascos -= 1
		gota.position = Vector2(pantalla.x / 2, pantalla.y * 0.76)
		gota.show()
		_actualizar_marcador()

func _process(delta: float) -> void:
	if not jugando:
		return
	# Cada acierto lo vuelve más rápido.
	tiempo += delta * (1.6 + aciertos * 0.6)
	diablo.position.x = pantalla.x / 2 + sin(tiempo) * pantalla.x * 0.36
	if not lanzando:
		return
	gota.position.y -= pantalla.y * 1.1 * delta
	if gota.position.y <= diablo.position.y + 40:
		if absf(gota.position.x - diablo.position.x) < pantalla.y * 0.13:
			_acierto()
		else:
			_fin_del_lanzamiento()

func _acierto() -> void:
	aciertos += 1
	diablo.modulate = Color(3, 3, 4)
	create_tween().tween_property(diablo, "modulate", Color.WHITE, 0.4)
	_fin_del_lanzamiento()

func _fin_del_lanzamiento() -> void:
	lanzando = false
	gota.hide()
	_actualizar_marcador()
	if aciertos >= ACIERTOS_PARA_GANAR:
		_ganar()
	elif frascos == 0:
		_perder()

func _ganar() -> void:
	jugando = false
	create_tween().tween_property(diablo, "scale", Vector2.ZERO, 1.2)
	await get_tree().create_timer(1.4).timeout
	Dialogo.terminado.connect(_ir_a.bind("res://Scenes/creditos.tscn"), CONNECT_ONE_SHOT)
	Dialogo.mostrar("Final secreto", [
		"Diablo: ¡Cómo te atreves a engañarme así! Algún día tendré tu alma...",
		"El Diablo arde y huye al infierno. Los diablillos se desvanecen.",
		"Cantuña: Toda acción tiene su reacción. No hace falta una mala decisión para ir más rápido.",
		"Cantuña: Todo toma el tiempo que debe tomar."
	])

func _perder() -> void:
	jugando = false
	GameState.piezas = 0  # así final.tscn muestra el final malo
	GameState.tiene_agua = false
	Dialogo.terminado.connect(_ir_a.bind("res://Scenes/final.tscn"), CONNECT_ONE_SHOT)
	Dialogo.mostrar("Diablo", ["Se te acabó el agua bendita. ¡Ahora vienes conmigo!"])

func _ir_a(ruta: String) -> void:
	get_tree().change_scene_to_file(ruta)
