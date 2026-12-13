extends Control

func _ready() -> void:
	var textos := {
		"bueno": "Amanece y falta un ladrillo. ¡Cantuña salvó su alma!",
		"malo": "El Diablo encontró el ladrillo y se llevó el alma de Cantuña.",
		"secreto": "Con la cruz y el agua bendita, Cantuña expulsa al Diablo."
	}
	$Texto.text = textos[GameState.final_obtenido()]
