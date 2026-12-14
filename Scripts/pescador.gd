extends Node2D

@export var nombre: String = "Aldeano"
@export var lineas: Array[String] = ["Hola, Cantuña."]
@onready var interactable: Area2D = $interactable

const DIALOGOS := {
	"Juan": [
		"Cantuña, se me rompió la cruz de mi abuelo en tres pedazos.",
		"Los perdí cerca de unos arbustos. Si los encuentras, quédate con ellos.",
		"Dicen que una cruz completa protege hasta del mismo Diablo."
	],
	"Pablo": [
		"¡Cantuña! Supe que los franciscanos te encargaron el atrio. No es poca cosa.",
		"Yo les tallé una caja de madera con una cruz. Está a un costado de la iglesia.",
		"Los viejos dicen que el maligno no puede ver lo que se guarda bajo ese signo."
	],
	"Hillary": [
		"Te ves preocupado, Cantuña. Las noches aquí no son tranquilas.",
		"Dicen que un frasco de agua bendita ahuyenta todo mal.",
		"Llévalo contigo. Nunca se sabe quién aparece en la oscuridad."
	],
	"Josue": [
		"No andes solo cuando cae el sol, Cantuña.",
		"Mi abuela decía que el Diablo conoce cada rincón de este pueblo.",
		"Si alguna vez quieres ocultarle algo, no confíes en ramas ni en paredes."
	],
	"Pescador": [
		"Buenos días, Cantuña. Hoy el agua está muy quieta.",
		"Las noches de este pueblo suelen ser aterradoras.",
		"Dicen que el agua bendecida en el pozo protege de todo mal."
	]
	
}

func _ready() -> void:
	interactable.interact = _on_interact

func _on_interact():
	var clave := String(name).capitalize()
	if not DIALOGOS.has(clave):
		clave = nombre
	if DIALOGOS.has(clave):
		Dialogo.mostrar(clave, DIALOGOS[clave])
	else:
		Dialogo.mostrar(nombre, lineas)
