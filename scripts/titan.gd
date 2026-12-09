extends CharacterBody2D

var health := 100
var attack_timer := 0.0
var target: Node2D
var left_leg_health := 60
var right_leg_health := 60
var left_arm_health := 60
var right_arm_health := 60

func _ready() -> void:
	add_to_group("titans")
	var shape := CollisionShape2D.new()
	var capsule := CapsuleShape2D.new()
	capsule.radius = 34
	capsule.height = 150
	shape.shape = capsule
	shape.position.y = -75
	add_child(shape)

func _physics_process(delta: float) -> void:
	attack_timer += delta
	if target == null:
		target = get_tree().get_first_node_in_group("player")
	if is_instance_valid(target):
		var distance := target.global_position.x - global_position.x
		if absf(distance) > 100:
			velocity.x = signf(distance) * 28.0
		else:
			velocity.x = 0
	move_and_slide()
	queue_redraw()

func _draw() -> void:
	# Corpo grande com nuca marcada como ponto fraco.
	draw_circle(Vector2(0, -158), 29, Color("#bd8c72"))
	draw_rect(Rect2(-34, -137, 68, 91), Color("#a66f5d"))
	draw_rect(Rect2(-29, -48, 25, 48), Color("#87604f"))
	draw_rect(Rect2(4, -48, 25, 48), Color("#87604f"))
	draw_rect(Rect2(-55, -128, 22, 82), Color("#a66f5d"))
	draw_rect(Rect2(33, -128, 22, 82), Color("#a66f5d"))
	draw_rect(Rect2(-12, -137, 24, 13), Color("#f2c56f"))
	draw_circle(Vector2(-10, -164), 4, Color("#241c1b"))
	draw_circle(Vector2(10, -164), 4, Color("#241c1b"))

func take_damage(part: String, amount: int) -> void:
	match part:
		"nape":
			health -= amount
			if health <= 0:
				queue_free()
		"left_leg":
			left_leg_health = maxi(0, left_leg_health - amount)
		"right_leg":
			right_leg_health = maxi(0, right_leg_health - amount)
		"left_arm":
			left_arm_health = maxi(0, left_arm_health - amount)
		"right_arm":
			right_arm_health = maxi(0, right_arm_health - amount)
