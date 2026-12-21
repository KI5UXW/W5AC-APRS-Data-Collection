#Requires AutoHotkey v2.0
#SingleInstance Force

Devices := [
    "(2- USB PnP Sound Device)",  ; DMK URI
]

SetLevels() {
    for name in Devices {
        try SoundSetMute(0, , "Speakers " name)
        try SoundSetVolume(50, , "Speakers " name)
        try SoundSetMute(0, , "Microphone " name)
        try SoundSetVolume(75, , "Microphone " name)
    }
}
Devices2 := [
    "(USB Audio Device)"          ; Digirig
]

SetLevels2() {
    for name in Devices2 {
        try SoundSetMute(0, , "Speakers " name)
        try SoundSetVolume(100, , "Speakers " name)
        try SoundSetMute(0, , "Microphone " name)
        try SoundSetVolume(30, , "Microphone " name)
    }
}

SetLevels()
SetLevels2()
SetTimer(SetLevels, 100)