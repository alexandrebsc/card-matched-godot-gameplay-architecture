extends Node

var is_to_resume := false

func _on_gameplay_screen_pause() -> void:
    if %CountDownAnimation.is_playing():
        is_to_resume = true
        %CountDownAnimation.pause()

func _on_gameplay_screen_resume() -> void:
    if is_to_resume:
        is_to_resume = false
        %CountDownAnimation.play()
