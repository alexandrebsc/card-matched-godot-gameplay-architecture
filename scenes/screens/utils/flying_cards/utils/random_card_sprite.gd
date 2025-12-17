class_name RandomCardSprite extends Control

@export var min_tilt_angle = 10
@export var max_tilt_angle = 20

@export var scale_ratio: float = 1

var tilt_sign = 1 ## Positive numbers, tilted to the right. Negative numbers, tilted to the left.

func _ready() -> void:
    %CardSprite.frame = randi() % (CardsConstants.CardSpriteFrame.BACK + 1)
    %CardSprite.rotation_degrees = randi() % (max_tilt_angle - min_tilt_angle + 1) + min_tilt_angle
    %CardSprite.rotation_degrees *= tilt_sign
    %CardSprite.scale = Vector2(scale_ratio, scale_ratio)