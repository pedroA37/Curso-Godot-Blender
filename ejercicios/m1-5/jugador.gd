extends Area2D
## Ejercicio m1-5: invulnerabilidad con contacto sostenido.
## La consigna completa está en la clase m1-5 de la plataforma, estación «Programar».
## Este archivo es lo único que tienes que modificar.

signal golpeado(vidas)

var vidas := 3
var invulnerable := false
var cuadros := 0


func _on_body_entered(_body: Node2D) -> void:
	if invulnerable:
		return
	golpeado.emit(vidas)
	vidas -= 1
	invulnerable = true
	cuadros = 30


func _process(_delta: float) -> void:
	if invulnerable:
		cuadros -= 1
		if cuadros <= 0:
			invulnerable = false
