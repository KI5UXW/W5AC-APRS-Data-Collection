#Requires AutoHotkey v2.0
#SingleInstance Force

Commit() {
	Run("C:\Users\W5AC\direwolf\gitCommitBat.bat")
}

Commit()
SetTimer(Commit, 3600000)

