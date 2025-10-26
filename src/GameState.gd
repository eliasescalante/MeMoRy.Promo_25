extends Node

var tiempo_total : float = 0.0
var jugando : bool = false

func _process(delta):
	if jugando:
		tiempo_total += delta

func iniciar():
	jugando = true

func pausar():
	jugando = false

func reiniciar():
	tiempo_total = 0
	jugando = false
