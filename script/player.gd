extends CharacterBody2D

@export var speed: float = 350

var is_playing = true

func _ready() -> void:
	EventBus.game_paused.connect(_on_game_paused)
	EventBus.game_playing.connect(_on_game_resumed)

func _physics_process(delta: float) -> void:
	var input_dir: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = input_dir * speed * (1 if is_playing else 0)
	move_and_slide()

func _on_game_paused() -> void:
	is_playing = false

func _on_game_resumed() -> void:
	is_playing = true

func _on_interactable_area_interacted() -> void:
	$PointLight2D.visible = not $PointLight2D.visible
