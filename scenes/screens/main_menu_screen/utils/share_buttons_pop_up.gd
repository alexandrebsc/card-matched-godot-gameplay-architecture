class_name ShareButtonsPopUp extends Control

func _on_facebook_button_pressed() -> void:
    GlobalAudio.play_normal_click()
    OS.shell_open("https://www.facebook.com/sharer/sharer.php?u=%s" % Constants.YOUTUBE_SHARE_VIDEO_URL)


func _on_reddit_button_pressed() -> void:
    GlobalAudio.play_normal_click()
    OS.shell_open("https://www.reddit.com/submit?url=%s&title=%s" % [Constants.YOUTUBE_SHARE_VIDEO_URL, Constants.SHARE_MESSAGE])


func _on_telegram_button_pressed() -> void:
    GlobalAudio.play_normal_click()
    OS.shell_open("https://t.me/share/url?url=%s&text=%s" % [Constants.YOUTUBE_SHARE_VIDEO_URL, Constants.SHARE_MESSAGE])


func _on_whats_app_button_pressed() -> void:
    GlobalAudio.play_normal_click()
    OS.shell_open("https://api.whatsapp.com/send?text=%s%%2E Trailer%%3A %s" % [Constants.SHARE_MESSAGE, Constants.YOUTUBE_SHARE_VIDEO_URL])


func _on_twitter_button_pressed() -> void:
    GlobalAudio.play_normal_click()
    OS.shell_open("https://twitter.com/intent/tweet?text=%s&url=%s" % [Constants.SHARE_MESSAGE, Constants.YOUTUBE_SHARE_VIDEO_URL])


func _on_done_pressed() -> void:
    GlobalAudio.play_normal_click()
    visible = false
