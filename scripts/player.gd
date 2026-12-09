extends CharacterBody2D

const GRAVITY := 1500.0
const MOVE_SPEED := 310.0
const JUMP_FORCE := -570.0
const HOOK_RANGE := 520.0

var camera_enabled := false
var hook_active := false
var hook_point := Vector2.ZERO
var gas := 100.0
var attack_cooldown := 0.0
var level := 1
var xp := 0
var strength := 1
var agility := 1
var resistance := 1
var technique := 1
var control := 1
var instinct := 1

func _ready() -> void:
	add_to_group("player")
	collision_layer = 1
	collision_mask = 1
	var shape := CollisionShape2D.new()
	var capsule := CapsuleShape2D.new()
	capsule.radius = 13
	capsule.height = 54
	shape.shape = capsule
	shape.position.y = -27
	add_child(shape)
	if camera_enabled:
		var camera := Camera2D.new()
		camera.position = Vector2(0, -180)
		camera.zoom = Vector2(1.0, 1.0)
		add_child(camera)

func _physics_process(delta: float) -> void:
	attack_cooldown = maxf(0.0, attack_cooldown - delta)
	if not is_on_floor():
		velocity.y += GRAVITY * delta
	else:
		if velocity.y > 0:
			velocity.y = 0
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_FORCE
	var direction := Input.get_axis("move_left", "move_right")
	if hook_active:
		var pull := (hook_point - global_position).normalized()
		velocity += pull * (900.0 + technique * 15.0) * delta
		gas = maxf(0.0, gas - 13.0 * delta)
		if gas <= 0.0 or Input.is_action_just_released("hook_left") or Input.is_action_just_released("hook_right"):
			hook_active = false
	else:
		velocity.x = move_toward(velocity.x, direction * MOVE_SPEED, 1500.0 * delta)
	if Input.is_action_just_pressed("hook_left"):
		_start_hook(global_position + Vector2(-HOOK_RANGE, -160))
	if Input.is_action_just_pressed("hook_right"):
		_start_hook(global_position + Vector2(HOOK_RANGE, -160))
	if Input.is_action_just_pressed("attack"):
		_attack()
	move_and_slide()
	queue_redraw()

func _start_hook(target: Vector2) -> void:
	if gas <= 0:
		return
	hook_active = true
	hook_point = target
	gas = maxf(0.0, gas - 3.0)

func _attack() -> void:
	if attack_cooldown > 0:
		return
	attack_cooldown = 0.45
	var enemies := get_tree().get_nodes_in_group("titans")
	for enemy in enemies:
		if is_instance_valid(enemy) and global_position.distance_to(enemy.global_position) < 115:
			var local_hit := enemy.global_position.y - global_position.y
			if local_hit < -45:
				get_tree().current_scene.report_hit("nape")
			else:
				get_tree().current_scene.report_hit("perna")
			return

func _draw() -> void:
	# Silhueta provisoria do soldado; sera substituida por sprites pixel art.
	draw_rect(Rect2(-10, -48, 20, 28), Color("#d8c8a4"))
	draw_circle(Vector2(0, -58), 10, Color("#d5ad83"))
	draw_rect(Rect2(-12, -21, 10, 21), Color("#51483c"))
	draw_rect(Rect2(2, -21, 10, 21), Color("#51483c"))
	draw_rect(Rect2(-17, -45, 5, 22), Color("#d9d1bd"))
	draw_rect(Rect2(12, -45, 5, 22), Color("#d9d1bd"))
	if hook_active:
		draw_line(Vector2.ZERO, to_local(hook_point), Color("#e8e2d3"), 2.0)
