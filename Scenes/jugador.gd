extends CharacterBody2D

const SPEED = 150
@onready var sonido_pasos: AudioStreamPlayer2D = $sonido_pasos
@onready var timer_pasos: Timer = $timer_pasos

func _ready() -> void:
	if GameState.entrada != "":
		var punto = owner.find_child(GameState.entrada, true, false)
		if punto:
			global_position = punto.global_position
			$Camera2D.reset_smoothing()

func _physics_process(delta: float) -> void:
	# Lee las 4 direcciones configuradas para WASD
	var direction := Input.get_vector(
		"mover_izquierda",
		"mover_derecha",
		"mover_arriba",
		"mover_abajo"
	)
	
	# Aplica la velocidad directamente (sin gravedad) y detiene al personaje al soltar las teclas
	velocity = direction * SPEED
	
	# ¡Esta línea es la que realmente mueve al personaje y maneja colisiones!
	move_and_slide()

	# 1. Primero verifica si el personaje se está moviendo
	if get_real_velocity().length() > 10.0:
		# 2. Solo si está en movimiento, revisa si ya toca reproducir el siguiente paso
		if timer_pasos.is_stopped():
			sonido_pasos.pitch_scale = randf_range(0.9, 1.1)
			sonido_pasos.play()
			timer_pasos.start()
	else:
		# Este else ahora SOLO se ejecuta cuando realmente te quedas quieto
		sonido_pasos.stop()
		timer_pasos.stop()

func _process(_delta: float) -> void:
	if Input.is_action_pressed("mover_derecha"):
		$Caminar.play("C dere")
	elif Input.is_action_pressed("mover_izquierda"):
		$Caminar.play("c izq")
	elif Input.is_action_pressed("mover_arriba"):
		$Caminar.play("C arriba")
	elif Input.is_action_pressed("mover_abajo"):
		$Caminar.play("c abajo")
	else:
		$Caminar.stop() # Detiene la animación cuando sueltas las teclas
