extends StaticBody2D


@onready var game_manager : Node2D = $"../../GameManager"


@export var vida_bloco : int

@export_group("Cores dos blocos")

@export var vermelho : Color 
@export var verde : Color
@export var azul : Color

func _ready() -> void:
	atualizar_cor()



func atualizar_cor () -> void:
	if vida_bloco == 3:
		modulate = verde
	elif vida_bloco  == 2:
		modulate = azul
	
	elif vida_bloco == 1:
		modulate = vermelho
		
	else: modulate = Color.WHITE	


func receber_dano() -> void:
	vida_bloco -=1
	
	if vida_bloco >=1:
		atualizar_cor()
		
	else: 
		game_manager.atualizar_contagem_blocos()
		queue_free()
