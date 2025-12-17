class_name PauseButtons extends MarginContainer

signal quit
signal retry
signal resume

func _ready() -> void:
    %Music.button_pressed = not SettingsScreen.is_music_enabled
    %Sounds.button_pressed = not SettingsScreen.is_sound_enabled

func _on_quit_pressed() -> void:
    GlobalAudio.play_back_click()
    SettingsScreen.save_settings()
    quit.emit()

func _on_retry_pressed() -> void:
    GlobalAudio.play_normal_click()
    SettingsScreen.save_settings()
    retry.emit()

func _on_resume_pressed() -> void:
    GlobalAudio.play_normal_click()
    SettingsScreen.save_settings()
    resume.emit()

func _on_music_toggled(toggled_on:bool) -> void:
    GlobalAudio.play_toggle_click(toggled_on)
    SettingsScreen.is_music_enabled = not toggled_on

func _on_sounds_toggled(toggled_on:bool) -> void:
    GlobalAudio.play_toggle_click(toggled_on)
    SettingsScreen.is_sound_enabled = not toggled_on
