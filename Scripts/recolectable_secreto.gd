extends Node2D
# Pieza de cruz o agua bendita. Necesita un hijo "interactable".

@export_enum("pieza", "agua") var tipo: String = "pieza"
@onready var interactable: Area2D = $interactable

static var recogidos := {}

func _ready() -> void:
	if GameState.piezas == 0 and not GameState.tiene_agua:
		recogidos.clear()  # partida nueva
	if recogidos.has(String(name)):
		_desaparecer()
		return
	z_index = 5
	interactable.interact = _on_interact

# Dibujo simple; si agregas un Sprite2D como hijo, se usa el tuyo.
func _draw() -> void:
	if has_node("Sprite2D"):
		return
	if tipo == "pieza":
		draw_rect(Rect2(-3, -8, 6, 16), Color("#FFC857"))
		draw_rect(Rect2(-8, -4, 16, 5), Color("#F29E4C"))
	else:
		draw_rect(Rect2(-2, -9, 4, 6), Color("#D9D3C7"))
		draw_circle(Vector2(0, 2), 6, Color("#4FC3F7"))

func _on_interact() -> void:
	if recogidos.has(String(name)):
		return
	recogidos[String(name)] = true
	var mensaje := "Un frasco de agua bendita. Puede servir contra el Diablo."
	if tipo == "pieza":
		GameState.piezas += 1
		mensaje = "Encontraste una pieza de la cruz (%d de 3)." % GameState.piezas
	else:
		GameState.tiene_agua = true
	_desaparecer()
	Dialogo.mostrar("Cantuña", [mensaje])

# Se oculta y se apaga (no se borra, para no romper la interacción en curso).
func _desaparecer() -> void:
	hide()
	$interactable.set_deferred("process_mode", Node.PROCESS_MODE_DISABLED)
