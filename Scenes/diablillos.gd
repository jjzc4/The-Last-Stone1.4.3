extends Area2D

signal diablillo_derrotado

@export var vida: int = 1 # Pon 2 en el Inspector al de ojos amarillos
@export var velocidad_vuelo: float = 130.0
@export var limite_izquierdo: float = -450.0
@export var limite_derecho: float = 450.0

var direccion: int = 1
var cayendo: bool = false
var velocidad_caida: float = 350.0

@onready var animacion: AnimatedSprite2D = $Diab_Lad

func _ready() -> void:
	_actualizar_animacion_vuelo()

func _process(delta: float) -> void:
	if cayendo:
		position.y += velocidad_caida * delta
		rotation += 3.0 * delta
		if global_position.y > 450:
			queue_free()
		return

	position.x += velocidad_vuelo * direccion * delta

	if position.x >= limite_derecho:
		direccion = -1
		_actualizar_animacion_vuelo()
	elif position.x <= limite_izquierdo:
		direccion = 1
		_actualizar_animacion_vuelo()

func _actualizar_animacion_vuelo() -> void:
	if not animacion or not animacion.sprite_frames:
		return
	# Ya no usamos flip_h porque tienes animaciones separadas para derecha e izquierda
	animacion.flip_h = false
	var nombre_anim := "fly_de" if direccion == 1 else "fly_iz"
	if animacion.sprite_frames.has_animation(nombre_anim):
		animacion.play(nombre_anim)

func recibir_piedrazo() -> void:
	if cayendo:
		return

	vida -= 1

	modulate = Color(1, 0.3, 0.3)
	await get_tree().create_timer(0.1).timeout
	modulate = Color.WHITE

	if vida <= 0:
		cayendo = true
		set_deferred("monitoring", false)
		set_deferred("monitorable", false)
		if animacion and animacion.sprite_frames and animacion.sprite_frames.has_animation("fall"):
			animacion.play("fall")
		diablillo_derrotado.emit()
