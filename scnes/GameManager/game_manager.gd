extends Node2D

@export_group("Controle de Blocos")

@export var blocos : Node2D 
@export var blocos_na_fase : int = 0

@export_group("Proxima fase")
@export var proxima_fase : String

@onready var tempo_de_espera : Timer = $Timer

func _ready() -> void:
	buscar_blocos()

func _process(delta: float) -> void:
		receber_inputs()
		
func receber_inputs () -> void : 
	if Input.is_action_pressed("Sair"):
		get_tree().quit()	
	
	elif Input.is_action_pressed("Reniciar"):
		get_tree().reload_current_scene()


func buscar_blocos() -> void :
#	vai percorrer os blocos da fase
	if blocos != null:
		for blocos in blocos.get_children():
			blocos_na_fase+=1


func atualizar_contagem_blocos() -> void:
	blocos_na_fase -=1
	
	if blocos_na_fase <= 0:
		tempo_de_espera.start()


func _on_timer_timeout() -> void:
		get_tree().change_scene_to_file(proxima_fase)
	
