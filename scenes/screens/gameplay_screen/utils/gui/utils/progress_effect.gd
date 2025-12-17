@tool
class_name ProgressEffect extends MarginContainer

signal configuration_updated

const RIGHT_PADDING = 6
const BOTTOM_PADDING = 6

@export var progress_under_texture: CompressedTexture2D:
    set(value):
        progress_under_texture = value
        configuration_updated.emit()

@export var progress_frame_texture: CompressedTexture2D:
    set(value):
        progress_frame_texture = value
        configuration_updated.emit()

@export var node2d_scale: float = 1:
    set(value):
        node2d_scale = value
        configuration_updated.emit()

var tween: Tween

func _get_configuration_warnings():
    if not progress_under_texture:
        return ["Must initialize property 'progress_under_texture'."]
    if not progress_frame_texture:
        return ["Must initialize property 'progress_frame_texture'."]
    return []

func _ready() -> void:
    if Engine.is_editor_hint():
        get_tree().edited_scene_root.set_editable_instance(self, true)
        configuration_updated.connect(__tool_adjust_configuration)
        return

    visible = false

func __tool_adjust_configuration() -> void:
    __tool_load_textures()
    %Node2D.scale = Vector2(node2d_scale, node2d_scale)
    __adjust_container_by_scale()

func __tool_load_textures() -> void:
    if progress_under_texture != null  and progress_frame_texture != null:
        %TextureProgressBar.texture_under = progress_under_texture
        %TextureProgressBar.texture_progress = progress_under_texture
        %TextureProgressBar.texture_over = progress_frame_texture

func __adjust_container_by_scale() -> void:
    var total_lenght = ceil(%TextureProgressBar.size.x * %Node2D.scale.x) + RIGHT_PADDING
    var total_height = ceil(%TextureProgressBar.size.y * %Node2D.scale.y) + BOTTOM_PADDING
    add_theme_constant_override('margin_right', total_lenght)
    add_theme_constant_override('margin_bottom', total_height)

func get_lenght_occupied() -> int:
    return get_theme_constant('margin_right') + get_theme_constant('margin_left')

func display_effect_progress(duration: float, callback: Callable) -> void:
    if tween != null and tween.is_running():
        tween.kill()

    tween = %TextureProgressBar.create_tween()
    tween.tween_property(self, 'visible', true, 0)
    tween.tween_callback(callback)
    %TextureProgressBar.value = %TextureProgressBar.max_value
    tween.tween_property(%TextureProgressBar, 'value', %TextureProgressBar.min_value, duration)
    tween.tween_property(self, 'visible', false, 0)
    tween.tween_callback(callback)

func stop_display_effect_progress() -> void:
    if tween != null and tween.is_running():
        tween.kill()
    visible = false

func _on_pause() -> void:
    if tween != null and tween.is_running():
        tween.pause()
    else:
        tween = null

func _on_resume() -> void:
    if tween != null:
        tween.play()