import wave
import struct
import math

sample_rate = 44100
duration = 8.0
num_samples = int(sample_rate * duration)

with wave.open('app/src/main/res/raw/bg_music.wav', 'w') as wav_file:
    wav_file.setnchannels(1)
    wav_file.setsampwidth(2)
    wav_file.setframerate(sample_rate)
    
    # C major pentatonic
    chords = [
        [261.63, 329.63, 392.00], # C Major
        [349.23, 440.00, 523.25]  # F Major
    ]
    
    for i in range(num_samples):
        t = float(i) / sample_rate
        chord_idx = int(t / 4.0) % 2
        freqs = chords[chord_idx]
        
        val = 0.0
        for f in freqs:
            val += math.sin(2 * math.pi * f * t) * 0.2
            
        # Add a little chime
        chime_t = t % 1.0
        chime_f = 523.25 if chord_idx == 0 else 698.46
        val += math.sin(2 * math.pi * chime_f * chime_t) * math.exp(-chime_t * 5) * 0.3
        
        # Fade in/out for seamless loop
        fade_in = min(1.0, t * 2)
        fade_out = min(1.0, (duration - t) * 2)
        val *= min(fade_in, fade_out)
        
        val = max(min(val, 1.0), -1.0)
        sample = int(val * 32767.0)
        wav_file.writeframes(struct.pack('<h', sample))
