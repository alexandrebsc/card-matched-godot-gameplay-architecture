class_name DonationScreen extends Screen

func _ready() -> void:
    %PixPopUp.visible = false
    %EthereumPopUp.visible = false

    %EthereumPopUp.messages[1] = Constants.ETHEREUM_DONATION_ADRESS
    %PixPopUp.messages[1] = Constants.PIX_DONATION_ADRESS

func _on_paypal_button_pressed() -> void:
    GlobalAudio.play_normal_click()
    OS.shell_open(Constants.PAYPAL_DONATION_LINK)

func _on_credit_card_button_pressed() -> void:
    _on_paypal_button_pressed()

func _on_debit_card_button_pressed() -> void:
    _on_paypal_button_pressed()

func _on_pix_button_pressed() -> void:
    GlobalAudio.play_normal_click()
    DisplayServer.clipboard_set(Constants.PIX_DONATION_ADRESS)
    %PixPopUp.visible = true

func _on_pix_pop_up_ok() -> void:
    %PixPopUp.visible = false

func _on_ethereum_button_pressed() -> void:
    GlobalAudio.play_normal_click()
    DisplayServer.clipboard_set(Constants.ETHEREUM_DONATION_ADRESS)
    %EthereumPopUp.visible = true

func _on_ethereum_pop_up_ok() -> void:
    %EthereumPopUp.visible = false

func _on_back_button_pressed() -> void:
    GlobalAudio.play_back_click()
    var new_screen = GlobalPreloaded.screens[Paths.MAIN_MENU_SCENE_PATH].instantiate()
    requested_change_screen.emit(new_screen)

func _notification(what: int) -> void:
    match what:
        NOTIFICATION_WM_GO_BACK_REQUEST:
            _on_back_button_pressed.call_deferred()