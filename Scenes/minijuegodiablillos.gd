extends Node2D

@export var escena_piedra: PackedScene

# Rutas exactas según tu árbol de nodos en la Foto 1
@onready var resortera: AnimatedSprite2D = $Resortera
@onready var punto_disparo: Marker2D = $"Resortera/Punto disparo"
@onready var contenedor_diablillos: Node2D = $diablillos

var diablillos_derrotados: int = 0
var total_diablillos: int = 5
var puede_disparar: bool = true

func _ready() -> void:
	resortera.play("idle")
	
	var conectados := 0
	for nodo in find_children("*", "Area2D", true, false):
		if nodo.has_signal("diablillo_derrotado"):
			nodo.diablillo_derrotado.connect(_on_diablillo_derrotado)
			conectados += 1
	print("Diablillos conectados: ", conectados)

func _input(event: InputEvent) -> void:
	if not puede_disparar or escena_piedra == null:
		return
		
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			# Al mantener presionado el clic, Cantuña estira la resortera
			resortera.play("stone_grab")
		else:
			# Al soltar el clic izquierdo, suelta la liga y dispara la piedra
			disparar_piedra()

func disparar_piedra() -> void:
	puede_disparar = false
	resortera.play("drop")
	
	var piedra = escena_piedra.instantiate()
	piedra.global_position = punto_disparo.global_position
	piedra.direccion = (get_global_mouse_position() - punto_disparo.global_position).normalized()
	add_child(piedra)
	
	# Espera un instante mientras termina la animación de soltar y vuelve a idle
	await get_tree().create_timer(0.4).timeout
	resortera.play("idle")
	puede_disparar = true

func _on_diablillo_derrotado() -> void:
	diablillos_derrotados += 1
	print("Diablillos caídos: ", diablillos_derrotados, " / ", total_diablillos)
	
	if diablillos_derrotados >= 5:
		set_process_input(false)  # ya no se puede disparar
		GameState.tiene_ladrillo = true
		GameState.diablillos_completado = true
		await get_tree().create_timer(2.0).timeout
		get_tree().change_scene_to_file("res://Scenes/noche.tscn")
