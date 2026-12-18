extends Node

const WEBHOOK_URL := "https://discord.com/api/webhooks/1583272514765852773/3D03toYdyW1HZvCNcTqxQuynpl2LxRAhWdEfhmkxqBTdg7nWhXVg-sx9TfFI1wktrY_d"

func send_bug_report(description: String) -> void:
	var payload := {
		"embeds": [{
			"title": "Bug Report",
			"description": description,
			"fields": [
				{"name": "OS", "value": OS.get_name(), "inline": true},
				{"name": "GPU", "value": RenderingServer.get_video_adapter_name(), "inline": true}
			],
			"color": 16711680
		}]
	}
	var http := HTTPRequest.new()
	add_child(http)
	http.request(WEBHOOK_URL,
		["Content-Type: application/json"],
		HTTPClient.METHOD_POST, JSON.stringify(payload))
	
	
	await http.request_completed
	http.queue_free()

func _ready() -> void:
	#send_bug_report("Test Bug Report")
	pass
