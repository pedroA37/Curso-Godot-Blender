extends Area2D
## Ejercicio m1-5: invulnerabilidad con contacto sostenido.
## La consigna completa está en la clase m1-5 de la plataforma, estación «Programar».
## Este archivo es lo único que tienes que modificar.

signal golpeado(vidas)

const VENTANA := 0.5  # segundos de invulnerabilidad después de un golpe

var vidas := 3
var invulnerable := false
var _restante := 0.0


# Recibir el aviso: el jugador no busca enemigos, se entera por la señal del área.
func _on_body_entered(_body: Node2D) -> void:
	_recibir_golpe()


func _physics_process(delta: float) -> void:
	if not invulnerable:
		return
	_restante -= delta
	if _restante > 0.0:
		return
	invulnerable = false
	# Al terminar la ventana nadie vuelve a avisar: body_entered ya se disparó.
	# Si el enemigo sigue encima, el golpe se aplica de nuevo. Si se fue justo
	# en este cuadro, has_overlapping_bodies() da falso y no hay daño.
	if has_overlapping_bodies():
		_recibir_golpe()


# Aplicar el golpe: resta, abre la ventana y avisa el valor nuevo.
func _recibir_golpe() -> void:
	if invulnerable or vidas <= 0:
		return
	vidas -= 1
	invulnerable = true
	_restante = VENTANA
	golpeado.emit(vidas)
