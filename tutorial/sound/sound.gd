class_name Sound extends Node2D

@onready var audio_player: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var audio_listener_2d: AudioListener2D = $AudioListener2D


func _on_h_slider_value_changed(value: float) -> void:
	audio_player.panning_strength = value


func _on_audio_stream_player_2d_finished() -> void:
	audio_player.play()


func _on_animation_player_animation_finished(_anim_name: StringName) -> void:
	animation_player.play("sound")


func _on_max_dist_slider_value_changed(value: float) -> void:
	audio_player.max_distance = value

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			audio_listener_2d.global_position = event.global_position
