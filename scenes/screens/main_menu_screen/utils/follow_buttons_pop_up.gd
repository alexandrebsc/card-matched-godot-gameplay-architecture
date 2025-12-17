extends Control

func _on_twitter_button_pressed() -> void:
    GlobalAudio.play_normal_click()
    OS.shell_open(Constants.TWITTER_FOLLOW_URL)

func _on_you_tube_button_pressed() -> void:
    GlobalAudio.play_normal_click()
    OS.shell_open(Constants.YOUTUBE_FOLLOW_URL)

func _on_reddit_button_pressed() -> void:
    GlobalAudio.play_normal_click()
    OS.shell_open(Constants.REDDIT_FOLLOW_URL)

func _on_done_pressed() -> void:
    GlobalAudio.play_normal_click()
    visible = false