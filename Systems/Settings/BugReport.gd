extends Control

@export var SubmitButton : Button

func _ready() -> void:
	SubmitButton.pressed.connect(SubmitReport)

var WhatHappenedString : String
var ReproductionStepsString : String
var SeverityLevel : int

@export var WhatHappenedInput : TextEdit
@export var ReproductionStepsInput : TextEdit
@export var SeverityInput : OptionButton

func SubmitReport():
	var FullReport : String
	
	WhatHappenedString = WhatHappenedInput.text
	ReproductionStepsString = ReproductionStepsInput.text
	SeverityLevel = SeverityInput.selected
	
	FullReport = "**What happened: **" +  WhatHappenedString
	FullReport += "\n"+"\n"
	FullReport += "**Steps to reproduce: **" + ReproductionStepsString
	FullReport += "\n"+"\n"
	FullReport += "**Severity: **"
	match SeverityLevel:
		1:
			FullReport+="Minor"
		2:
			FullReport+="Major"
		3:
			FullReport+="Critical"
		-1:
			FullReport+="No severity given"
	
	Debugging.send_bug_report(FullReport)
	$AcceptDialog.popup()
	WhatHappenedInput.text = ""
	ReproductionStepsInput.text = ""
	SeverityInput.selected = -1
	
