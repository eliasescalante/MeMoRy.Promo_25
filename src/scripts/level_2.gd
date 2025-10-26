extends Node2D

@onready var contenedor = $CartaContainer
var cartas_seleccionadas : Array = []
var valores_disponibles = ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18"] # 9 valores = 18 cartas
var bloqueando_input : bool = false
var music = AudioManager.get_node("Nivel")
var music_last_card = AudioManager.get_node("SonidoDeCartaFinal")

func _ready():
	iniciar_juego()

func _process(delta: float) -> void:
	music_in_loop()
	
func iniciar_juego():
	var baraja = generar_baraja()
	baraja.shuffle()
	colocar_cartas(baraja)

func generar_baraja() -> Array:
	var baraja = []
	# 1️⃣ Elegir 4 valores únicos de los 18 disponibles
	var seleccion = []
	while seleccion.size() < 4:
		var valor = valores_disponibles[randi() % valores_disponibles.size()]
		if not valor in seleccion:
			seleccion.append(valor)
	
	# 2️⃣ Crear pares de esas 4 cartas (8 en total)
	for valor in seleccion:
		baraja.append(valor)
		baraja.append(valor)
	
	return baraja
	#for valor in valores_disponibles:
	#	baraja.append(valor)
	#	baraja.append(valor)  # Agregamos el par
		
	#while baraja.size() < 36:
	#	var valor_extra = valores_disponibles[randi() % valores_disponibles.size()]
	#	baraja.append(valor_extra)
	#	baraja.append(valor_extra)
	#var extras = 36 - baraja.size()
	#for i in range(int(extras / 2)):
	#	var valor_extra = valores_disponibles[i % valores_disponibles.size()]
	#	baraja.append(valor_extra)
	#	baraja.append(valor_extra)	
	#baraja.resize(36)  # Por si se pasó de 36
	#return baraja

func colocar_cartas(baraja: Array):
	var filas = 2
	var columnas = 4
	var indice = 0
	for y in range(filas):
		for x in range(columnas):
			var carta = preload("res://src/scenes/entities/cards.tscn").instantiate()
			carta.valor = baraja[indice]
			carta.connect("carta_seleccionada", Callable(self, "_on_carta_seleccionada"))
			# Forzar que la posición y la visualización se apliquen después de que la carta esté lista
			carta.call_deferred("set_position", Vector2(x * 250, y * 250))
			
			#carta.position = Vector2(x * 200, y * 200)  # Ajusta según tamaño de carta
			contenedor.add_child(carta)
			
			carta.volteada = true
			carta.sprite.play(carta.valor)
			
			indice += 1
			print("Baraja mezclada: ", baraja)

	get_tree().create_timer(2.5).connect("timeout", Callable(self, "_ocultar_todas"))

func _on_carta_seleccionada(carta):
	if bloqueando_input:
		return
		
	cartas_seleccionadas.append(carta)
	
	# Bloquear clicks apenas se gira la primera carta
	if cartas_seleccionadas.size() == 1:
		bloqueando_input = false  # todavía puede dar vuelta la segunda
	elif cartas_seleccionadas.size() == 2:
		bloqueando_input = true
		# Deshabilitar input temporalmente en todas las cartas visibles
		for c in contenedor.get_children():
			c.set_input_enabled(false)
			
		await get_tree().create_timer(1.0).timeout
		_comprobar_pareja()
	if carta in cartas_seleccionadas:
		return
	
	#cartas_seleccionadas.append(carta)
	
	#if cartas_seleccionadas.size() == 2:
	#	bloqueando_input = true
	#	for c in cartas_seleccionadas:
	#		c.set_input_enabled(false)
	#	get_tree().create_timer(1.0).connect("timeout", Callable(self, "_comprobar_pareja"))

func _comprobar_pareja():
	var carta1 = cartas_seleccionadas[0]
	var carta2 = cartas_seleccionadas[1]

	if carta1.valor == carta2.valor:
		carta1.ocultar()
		carta2.ocultar()
		
			# Ver cuántas cartas siguen visibles
		var cartas_restantes = contenedor.get_children().filter(func(c): return c.visible)
		# Solo reproducir el sonido de acierto si no era la última pareja
		if cartas_restantes.size() > 0:
			AudioManager.get_node("Yay").play()
	else:
		carta1.volteada = false
		carta1.sprite.play("reverso")
		carta2.volteada = false
		carta2.sprite.play("reverso")
		AudioManager.get_node("No").play()
	
	cartas_seleccionadas.clear()
	
	for c in contenedor.get_children():
		if c.visible:
			c.set_input_enabled(true)
	
	bloqueando_input = false
	comprobar_fin_juego()

func comprobar_fin_juego():
	var cartas_visibles = contenedor.get_children().filter(func(c): return c.visible)
	if cartas_visibles.is_empty():
		print("🎉 ¡Ganaste!")
		music_last_card.play()
		get_tree().change_scene_to_file("res://src/scenes/levels/level_3.tscn")

func _ocultar_todas():
	for carta in contenedor.get_children():
		carta.volteada = false
		carta.sprite.play("reverso")
		carta.set_input_enabled(true)

func music_in_loop():
	if not music.is_playing():
		music.play()
