extends CharacterBody3D

# ---MOVEMENT VARIABLES--- #
var speed
const WALK_SPEED := 6.0
const SPRINT_SPEED := 12.0
const MOVEMENT_MULTIPLIER := 7.0

const JUMP_VELOCITY := 4.5

const SENSITIVTY := 0.003

# ---HEADBOB VARIABLES--- #
var bob_enabled := false
const BOB_FREQUENCY := 2.0
const BOB_AMPLITUDE := 0.055
var t_bob = 0.0

const BASE_FOV := 75.0
const FOV_CHANGE := 0.0

const FOOTSTEP_WALK_INTERVAL := 0.45
const FOOTSTEP_SPRINT_INTERVAL := 0.3
var footstep_timer := 0.0

# ---CAMERA VARIABLES--- #
@onready var head: Node3D = $Head
@onready var camera: Camera3D = $Head/Camera3D

# ---VARIABLES...that are uhh...important for...other nodes?--- #
var can_move := true

# ---HEALTH VARIABLES--- #
var max_health := 100
var health := max_health

@onready var health_bar : TextureProgressBar = %HealthBar
@onready var health_label : Label = %HealthLabel

@onready var i_frame_timer: Timer = $IFrameTimer

# ---WEAPON VARIABLES--- #
var current_weapon := "none"
var weapon_ready := true
@onready var weapon_sprite := %Weapon
@onready var shoot_delay_timer: Timer = $ShootDelayTimer
var weapon_damage := 1
@onready var hitscan_ray_cast: RayCast3D = $Head/Camera3D/HitscanRayCast
const MAX_CAMERA_SHAKE_AMOUNT := 0.3

func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

	add_to_group("player")

	health_bar.max_value = max_health
	i_frame_timer.wait_time = 1.5

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		head.rotate_y(-event.relative.x * SENSITIVTY)
		camera.rotate_x(-event.relative.y * SENSITIVTY)
		camera.rotation.x = clamp(camera.rotation.x, deg_to_rad(-100), deg_to_rad(100))

func _physics_process(delta: float) -> void:
	if !is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("jump") and is_on_floor() and can_move:
		velocity.y = JUMP_VELOCITY
	
	if Input.is_action_pressed("sprint"):
		speed = SPRINT_SPEED
	else:
		speed = WALK_SPEED

	var input_dir := Input.get_vector("left", "right", "up", "down")
	var direction := (head.transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if can_move:
		if is_on_floor():
			if direction:
				velocity.x = lerp(velocity.x, direction.x * speed, delta * MOVEMENT_MULTIPLIER)
				velocity.z = lerp(velocity.z, direction.z * speed, delta * MOVEMENT_MULTIPLIER)
			else:
				velocity.x = lerp(velocity.x, direction.x * speed, delta * MOVEMENT_MULTIPLIER)
				velocity.z = lerp(velocity.z, direction.z * speed, delta * MOVEMENT_MULTIPLIER)
		else:
			velocity.x = lerp(velocity.x, direction.x * speed, delta * 1.8)
			velocity.z = lerp(velocity.z, direction.z * speed, delta * 1.8)

	if bob_enabled:
		t_bob += delta * velocity.length() * float(is_on_floor())
		camera.transform.origin = _headbob(t_bob)

	var target_fov = BASE_FOV + FOV_CHANGE * clamp(velocity.length(), 0.5, SPRINT_SPEED * 2)
	camera.fov = lerp(camera.fov, target_fov, delta * 8.0)

	move_and_slide()

func _process(_delta: float) -> void:
	health_bar.value = health
	health_label.text = str(health)

	if Input.is_action_pressed("mouse1") and weapon_ready and shoot_delay_timer.is_stopped():
		shoot()

	if Input.is_action_just_pressed("second_slot") and SaveFile.unlocked_weapons.has("pistol") and current_weapon != "pistol":
		swap_weapon("pistol")

func shoot():
	match current_weapon:
		"pistol":
			weapon_damage = 1
			shoot_delay_timer.wait_time = 0.07
			shoot_delay_timer.start()
			weapon_sprite.play("pistol_shoot")
			weapon_ready = false
			if hitscan_ray_cast.is_colliding():
				var target = hitscan_ray_cast.get_collider()
				if target.is_in_group("enemy"):
					target.hit()
				else:
					BulletDecalPool.spawn_bullet_decal(hitscan_ray_cast.get_collision_point(), hitscan_ray_cast.get_collision_normal(), target)

# ---SWAP TO WEAPON AND PLAY RESPECTIVE WEAPON RAISING ANIMATION---#
func swap_weapon(weapon):
	current_weapon = weapon
	match weapon:
		"pistol":
			weapon_ready = false
			weapon_sprite.play("pistol_raise")

# ---PLAY WEAPON IDLE AFTER AN ANIMATION IS FINISHED--- #
func _on_weapon_animation_finished() -> void:
	weapon_ready = true
	match current_weapon:
		"pistol":
			weapon_sprite.play("pistol_idle")

# ---TAKING DAMAGE--- #
func hit(damage):
	if i_frame_timer.is_stopped():
		if health > damage:
			health -= damage
			i_frame_timer.start()
		else:
			death()

func death():
	#temporary, should make a real death screen and stuff
	get_tree().reload_current_scene()

func disable_move():
	can_move = false
	velocity = Vector3.ZERO

func enable_move():
	can_move = true

func _headbob(time):
	var pos = Vector3.ZERO
	pos.y = sin(time * BOB_FREQUENCY) * BOB_AMPLITUDE
	pos.x = cos(time * BOB_FREQUENCY / 2) * BOB_AMPLITUDE
	return pos
