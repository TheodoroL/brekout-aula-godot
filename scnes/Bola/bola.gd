extends Area2D

@onready var timer_bola : Timer = $Timer
@onready var som_jogador : AudioStreamPlayer =$SomJogador
@onready var som_blocos : AudioStreamPlayer =$SomBlocos

var velocidade : float = 400
var posicao_inicial :Vector2 = Vector2(400,500)
var dirececao_inicial : Vector2 = Vector2.ZERO
var nova_direcao : Vector2 = Vector2.ZERO

var primeiro_lancamento : bool  = true
var caiu_tela : bool = false # variavel que verifica se a bola caiu da tela

var y_minimo : float = 0
var y_maximo : float = 600

var x_minimo : float = 0
var x_maximo : float = 800

func _ready() -> void:
	resetar_bola()
	
	
func _process(delta: float) -> void:
	if primeiro_lancamento:
		if Input.is_action_just_pressed("Lançar Bola"):
			escolher_posicao_bola()
			primeiro_lancamento = false
			
	movimentar_bola(delta)
	verificar_posicao_bola()
	

func  resetar_bola () -> void:
	position = posicao_inicial

func escolher_posicao_bola() -> void :
	var x_aleatorio = [-1, 1].pick_random()
	
	dirececao_inicial = Vector2(x_aleatorio, -1)
	nova_direcao = dirececao_inicial
	
func movimentar_bola(delta: float) -> void:
	position += nova_direcao * velocidade *delta

#função que faz colisão da bola nas parede
func verificar_posicao_bola() -> void:
#	verifica se a bola está na tela
	if position.y <= y_maximo:
#		se a bola etiver para baixo, ela vai subir e vice versa
		if position.y <= y_minimo:
			nova_direcao.y *=-1
			som_blocos.play()
		
#		condição vai verificar se vai para esquerda ou direita	
		if position.x <= x_minimo or position.x >=  x_maximo:
			nova_direcao.x *=-1
		
			som_blocos.play()

	if position.y >= y_maximo and not caiu_tela:
		timer_bola.start()
		caiu_tela = true

func sair_da_tela() -> void:
	nova_direcao = Vector2.ZERO
	primeiro_lancamento = true
	resetar_bola()
# se a bola colidir com o jogador, ele vai subir para cima
func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("jogadores"):
		som_jogador.play()
		nova_direcao.y *=-1
	
#se colidir com blocos, ele vai receber dano e ainda rebater a bela	
	if body.is_in_group("blocos"):
		som_blocos.play()
		body.receber_dano()
		nova_direcao.y *=-1
		

func _on_timer_timeout() -> void:
	sair_da_tela()
	caiu_tela = false
