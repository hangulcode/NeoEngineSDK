bool ReadLine(string line, string language) {
    if (!Services.Sound.HasSpeech(language)) return false;
    return Services.Sound.Speak(line, language, "voices/merchant.json", 1.0, 0.82, false);
}
