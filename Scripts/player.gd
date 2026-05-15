extends RigidBody3D

@onready var body = $Body
@onready var head = $Body/Head
@onready var floor_check = $FloorCheck
@onready var GunPoint = $Body/Head/GunPoint
@onready var raycast = $Body/Head/RayCast

@onready var pickableScript = preload("res://Scripts/pickableObject.gd")

@export var Walk_Speed = 10
@export var Sprint_Speed = 15
@export var JumpHeight = 500
@export var Force = 10
@export var Mouse_Sensitivity = 0.3


var Speed = 10
var velocity = Vector3()
var Grabbed = false
var ObjectInHand = []

func  _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		body.rotate_y(deg_to_rad(-event.relative.x)*Mouse_Sensitivity)
		head.rotate_x(deg_to_rad(-event.relative.y)*Mouse_Sensitivity)
		head.rotation_degrees.x = clamp(head.rotation_degrees.x,-90,90)

func  _ready() -> void:
	print(get_class())
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _physics_process(delta: float) -> void:
	MovementManager(delta)
		
	GravityGun()

func MovementManager(delta):
	var inputVector = -Vector3(Input.get_axis("Left","Right"),0,-Input.get_axis("Backward","Forward")).normalized()
	
	var dir = inputVector.rotated(Vector3.UP,body.rotation.y)*Speed*delta
	apply_central_force(Vector3.UP*int(Input.is_action_just_pressed("Jump"))*int(is_on_floor())*JumpHeight*mass)
	velocity = lerp(velocity,dir,Speed*delta)
	move_and_collide(velocity)
	
	

func GravityGun():
	
	if raycast.is_colliding():
		var collider = raycast.get_collider()
		
		if collider.get_class() == "RigidBody3D":
			
			if collider.get_script()==pickableScript:
				if Input.is_action_just_pressed("Push"):
					Grabbed = false
					collider.push(self)
				if Input.is_action_just_pressed("Pull"):
					Grabbed = !Grabbed
				if Grabbed and len(ObjectInHand)==0:ObjectInHand.append(collider.name)
				else:ObjectInHand = []
				collider.Grabbed = Grabbed

				
			else:
				collider.set_script(pickableScript)
func is_on_floor() -> bool: 
	if floor_check.is_colliding():
		
		return true
	else:
		return false
	
