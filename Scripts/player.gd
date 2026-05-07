extends Area2D
signal hit
@export var speed = 400
var screen_size

# Tracks the last direction the player was moving
var last_direction = "down"  # default idle on game start

func _ready():
	screen_size = get_viewport_rect().size

func _process(delta):
	var velocity = Vector2.ZERO
	if Input.is_action_pressed("move_right"):
		velocity.x += 1
	if Input.is_action_pressed("move_left"):
		velocity.x -= 1
	if Input.is_action_pressed("move_down"):
		velocity.y += 1
	if Input.is_action_pressed("move_up"):
		velocity.y -= 1

	if velocity.length() > 0:
		velocity = velocity.normalized() * speed

		# Play movement animation + remember last direction
		if Input.is_action_pressed("move_left"):
			$AnimatedSprite2D.animation = "left"
			last_direction = "left"
		elif Input.is_action_pressed("move_right"):
			$AnimatedSprite2D.animation = "right"
			last_direction = "right"
		elif Input.is_action_pressed("move_up"):
			$AnimatedSprite2D.animation = "up"
			last_direction = "up"
		elif Input.is_action_pressed("move_down"):
			$AnimatedSprite2D.animation = "down"
			last_direction = "down"

		$AnimatedSprite2D.flip_h = false
		$AnimatedSprite2D.flip_v = false
		$AnimatedSprite2D.play()

	else:
		# Stopped — show idle facing last direction
		$AnimatedSprite2D.animation = "idle_" + last_direction
		$AnimatedSprite2D.play()

	position += velocity * delta
	position = position.clamp(Vector2.ZERO, screen_size)

func _on_body_entered(body: Node2D):
	hide()
	hit.emit()
	$CollisionShape2D.set_deferred("disabled", true)

func start(pos):
	position = pos
	show()
	$CollisionShape2D.disabled = false
	$AnimatedSprite2D.animation = "idle_" + last_direction
	$AnimatedSprite2D.play()
