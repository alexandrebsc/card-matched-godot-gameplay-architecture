@tool

class_name Crown extends Control

signal configuration_updated

@export var crown_type: ChallengeConstants.ChallengeLevel:
    set(value):
        crown_type = value
        configuration_updated.emit()

func _ready() -> void:
    configuration_updated.emit()

func _on_configuration_updated() -> void:
    match crown_type:
        ChallengeConstants.ChallengeLevel.NONE:
            %AnimationPlayer.play(&'no_crown')
        ChallengeConstants.ChallengeLevel.NOVICE:
            %AnimationPlayer.play(&'novice_crown')
        ChallengeConstants.ChallengeLevel.APPRENTICE:
            %AnimationPlayer.play(&'apprentice_crown')
        ChallengeConstants.ChallengeLevel.EXPERT:
            %AnimationPlayer.play(&'expert_crown')
        ChallengeConstants.ChallengeLevel.MASTER:
            %AnimationPlayer.play(&'master_crown')
        ChallengeConstants.ChallengeLevel.GRANDMASTER:
            %AnimationPlayer.play(&'grandmaster_crown')