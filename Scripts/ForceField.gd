extends Node3D

@export var field_radius:float
@export var field_area:Area3D
@export var field_strength:float



func _ready() -> void:
	field_area.get_node("CollisionShape3D").shape.radius = field_radius

func _physics_process(delta: float) -> void:
	
	ApplyForce()
	

func  ApplyForce():
	for bod in field_area.get_overlapping_bodies():
		if bod.is_class("RigidBody3D") and bod != self:
			
			var distance_factor = global_position.distance_squared_to(bod.global_position)
			bod.apply_central_impulse((global_transform.origin-bod.global_transform.origin)*field_strength/distance_factor)
			
