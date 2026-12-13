extends Node2D

# Señal para avisar al minijuego cuando este diablillo caiga
signal diablillo_derrotado

@export var vida: int = 1
@export var velocidad_vuelo: float = 120.0
@export var limite_izquierdo: float = -450.0
@export var limite_derecho: float = 450.0

var direccion: int = 1
var cayendo: bool = false
var velocidad_caida: float = 350.0

@onready var animacion: AnimatedSprite2D = $Diab_Lad # Ajusta si el nodo de animación tiene otro nombre

func _ready() -> void:
	# Si empieza mirando a la izquierda, ajustamos dirección
	if direccion == -1:
		animacion.flip_h = true

func _process(delta: float) -> void:
	if cayendo:
		# Animación y movimiento de caída al ser derrotado
		position.y += velocidad_caida * delta
		rotation += 5.0 * delta # Gira un poco mientras cae
		if position.y > 400: # Cuando sale por abajo de la pantalla se elimina
			queue_free()
		return

	# Movimiento horizontal patrullando el cielo de la iglesia
	position.x += velocidad_vuelo * direccion * delta
	
	if position.x >= limite_derecho:
		direccion = -1
		animacion.flip_h = true
	elif position.x <= limite_izquierdo:
		direccion = 1
		animacion.flip_h = false

func recibir_piedrazo() -> void:
	if cayendo:
		return
		
	vida -= 1
	
	# Efecto visual rápido de parpadeo rojo al recibir impacto
	modulate = Color(1, 0.3, 0.3)
	await get_tree().create_timer(0.1).timeout
	modulate = Color.WHITE
	
	if vida <= 0:
		cayendo = true
		diablillo_derrotado.emit()
		# Si tienes una animación llamada "caer", descomenta la siguiente línea:
		animacion.play("fall")
