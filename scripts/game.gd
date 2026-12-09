extends Node2D

const PLAYER_SCRIPT = preload("res://scripts/player.gd")
const TITAN_SCRIPT = preload("res://scripts/titan.gd")

var player: CharacterBody2D
var titan: CharacterBody2D
var world_time := 0.0
var message := "RECRUTA — sobreviva e alcance a nuca do Tita."

func _ready() -> void:
	_build_world()
	_create_floor()
	player = CharacterBody2D.new()
	player.set_script(PLAYER_SCRIPT)
	player.position = Vector2(260, 500)
	player.camera_enabled = true
	add_child(player)
	titan = CharacterBody2D.new()
	titan.set_script(TITAN_SCRIPT)
	titan.position = Vector2(900, 470)
	add_child(titan)

func _build_world() -> void:
	queue_redraw()

func _process(delta: float) -> void:
	world_time += delta
	queue_redraw()

func _draw() -> void:
	var ground_y := 590.0
	draw_rect(Rect2(-2000, ground_y, 6000, 500), Color("#65734d"))
	# Cidade murada ao fundo
	for i in range(12):
		var x := float(i) * 150.0 - 100.0
		var h := 100.0 + float((i * 37) % 90)
		draw_rect(Rect2(x, ground_y - h, 105, h), Color("#a99a7d"))
		draw_rect(Rect2(x + 12, ground_y - h + 18, 18, 25), Color("#46515a"))
		draw_rect(Rect2(x + 52, ground_y - h + 18, 18, 25), Color("#46515a"))
	# Muralha distante
	draw_rect(Rect2(-2000, 340, 6000, 24), Color("#d1c5a8"))
	draw_rect(Rect2(-2000, 364, 6000, 10), Color("#817965"))
	# Árvores da lateral do cenário
	for i in range(18):
		var x := float(i) * 125.0 + 30.0
		draw_rect(Rect2(x, 430, 15, 160), Color("#594532"))
		draw_circle(Vector2(x + 8, 420), 48, Color("#345b3d"))
	# HUD
	draw_rect(Rect2(18, 18, 430, 94), Color(0.05, 0.07, 0.09, 0.82))
	draw_string(ThemeDB.fallback_font, Vector2(34, 46), "ATAQUE AOS TITAS 2D  |  RECRUTA", HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color.WHITE)
	draw_string(ThemeDB.fallback_font, Vector2(34, 74), "A/D mover  ESPACO saltar  Q/E ganchos  F atacar", HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color("#e8dfc8"))
	draw_string(ThemeDB.fallback_font, Vector2(34, 98), message, HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color("#f2c879"))

func report_hit(part: String) -> void:
	if part == "nape":
		message = "NUCA ATINGIDA! Tita eliminado. +XP"
		if is_instance_valid(titan):
			titan.queue_free()
	else:
		message = "Voce atingiu: " + part + ". Mire na nuca!"

func _create_floor() -> void:
	var floor_body := StaticBody2D.new()
	floor_body.position = Vector2(1000, 640)
	var floor_shape := CollisionShape2D.new()
	var rectangle := RectangleShape2D.new()
	rectangle.size = Vector2(6000, 100)
	floor_shape.shape = rectangle
	floor_body.add_child(floor_shape)
	add_child(floor_body)
