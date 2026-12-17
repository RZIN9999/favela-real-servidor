extends SceneTree
## Servidor de internet do Favela Real 3D.
## Rodar: godot --headless --path . --script servidor.gd
## A porta vem da variavel PORT (o Render define sozinho); sem ela usa 8910.

const Sala = preload("res://sala_servidor.gd")

var _srv = Sala.new()
var _t_log := 0.0


func _initialize() -> void:
	var porta := Sala.PORTA
	var env := OS.get_environment("PORT")
	if env.is_valid_int():
		porta = env.to_int()
	var erro: int = _srv.iniciar(porta)
	if erro != OK:
		push_error("Nao consegui abrir a porta %d (erro %d)" % [porta, erro])
		quit(1)
		return
	print("Servidor Favela Real no ar. Porta %d, protocolo v%d" % [porta, Sala.VERSAO])


func _process(delta: float) -> bool:
	_srv.processar()
	_t_log += delta
	if _t_log >= 300.0:
		_t_log = 0.0
		print("Salas abertas: %d | conectados: %d" % [_srv._salas.size(), _srv._gente.size()])
	return false
