class_name TutorialPopUp extends PopUp

var wait := 0.0

func _ready() -> void:
    visible = false
    GlobalAudio.play_tutorial_pop_up()
    if wait > 0:
        await get_tree().create_timer(wait).timeout
    visible = true
    super._ready()
