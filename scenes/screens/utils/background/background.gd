class_name Background extends Control

enum BackgroundTypes {
    WOOD_LINES,
    WOOD_BLOCKS,
}

const BackgroundResource = {
    BackgroundTypes.WOOD_LINES: 'res://scenes/screens/utils/background/assets/wood_lines_background_texture.tres',
    BackgroundTypes.WOOD_BLOCKS: 'res://scenes/screens/utils/background/assets/wood_blocks_background_texture.tres',
}

func _ready():
    __adjust_background_repeat()
    get_tree().get_root().size_changed.connect(__adjust_background_repeat)

func __adjust_background_repeat() -> void:
    for child in get_children():
        if child is Sprite2D:
            child.texture_repeat = CanvasItem.TEXTURE_REPEAT_ENABLED
            child.region_enabled = true
            
            var viewport_rect := get_viewport().get_visible_rect()
            if child.is_in_group('effects_sprite'):
                var region_rect := Rect2(viewport_rect.position, viewport_rect.size * Vector2(1, 4))
                child.region_rect = region_rect
            else:
                child.region_rect = viewport_rect

func set_background(type: BackgroundTypes):
    %Background.texture = load(BackgroundResource[type])

func disable_light_effect():
    get_tree().call_group('effects_sprite', 'set_visible', false)
    disable_animation()

func disable_animation():
    %EffectsAnimation.active = false