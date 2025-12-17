@tool
class_name CardSprite extends Control

signal configuration_updated

@export var linear_scale: float = 1:
    set(value):
        assert(value >= 1, '`linear_scale` was only developed for values greater than 1')
        linear_scale = value
        configuration_updated.emit()

@export var sprite_frame: int:
    set(value):
        sprite_frame = value
        configuration_updated.emit()

var centralized_global_position: Vector2:
    set(value):
        %Marker2D.global_position = value
    get():
        return %Marker2D.global_position

var visibily: bool:
    set(value):
        %Sprite2D.visible = value

func get_sprite_frame() -> int:
    return %Sprite2D.frame

func play_placed_audio() -> void:
    GlobalAudio.play_sound_effect(%PlacedAudio)

func _on_configuration_updated() -> void:
    %Sprite2D.frame = sprite_frame

    %Sprite2D.scale = Vector2(linear_scale, linear_scale)    
    var center_offset: float = linear_scale * 32
    %Marker2D.position = Vector2(center_offset, center_offset)
