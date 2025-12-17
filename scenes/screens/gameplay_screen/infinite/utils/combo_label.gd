@tool

class_name ComboLabel extends HBoxContainer

signal configuration_updated

@export var font_size: int:
    set(value):
        font_size = value        
        configuration_updated.emit()

@export var label_text: String:
    set(value):
        label_text = value
        configuration_updated.emit()

@export var score_text: String:
    set(value):
        score_text = value
        configuration_updated.emit()


func _on_configuration_updated():
    %Score.text = score_text
    %Label.text = label_text

    %Label.add_theme_font_size_override('font_size', font_size)
    %Score.add_theme_font_size_override('font_size', font_size)