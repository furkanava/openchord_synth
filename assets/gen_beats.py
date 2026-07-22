import wave, struct, math, random

sample_rate = 44100

def generate_loop(filename, bpm, pattern_kick, pattern_snare, pattern_hihat, lo_fi=False, duration_beats=4):
    beat_dur = 60.0 / bpm
    duration = duration_beats * beat_dur
    num_samples = int(sample_rate * duration)
    audio = [0.0] * num_samples

    def add_kick(start_time):
        start_samp = int(start_time * sample_rate)
        dur = 0.2
        for i in range(int(dur * sample_rate)):
            if start_samp + i >= num_samples: break
            t = i / sample_rate
            freq = max(40, 150 - (120 * (t/dur)))
            env = math.exp(-t * 20)
            audio[start_samp + i] += math.sin(2 * math.pi * freq * t) * env * 0.9

    def add_snare(start_time):
        start_samp = int(start_time * sample_rate)
        dur = 0.25
        for i in range(int(dur * sample_rate)):
            if start_samp + i >= num_samples: break
            t = i / sample_rate
            env = math.exp(-t * (10 if lo_fi else 15))
            tone = math.sin(2 * math.pi * (150 if lo_fi else 200) * t) * 0.3
            noise = random.uniform(-1, 1) * (0.5 if lo_fi else 0.7)
            audio[start_samp + i] += (tone + noise) * env * 0.7

    def add_hihat(start_time, accent=False):
        start_samp = int(start_time * sample_rate)
        dur = 0.08 if accent else 0.04
        for i in range(int(dur * sample_rate)):
            if start_samp + i >= num_samples: break
            t = i / sample_rate
            env = math.exp(-t * (25 if lo_fi else 40))
            noise = random.uniform(-1, 1)
            audio[start_samp + i] += noise * env * (0.4 if accent else 0.2)

    for b in pattern_kick: add_kick(b * beat_dur)
    for b in pattern_snare: add_snare(b * beat_dur)
    for b in pattern_hihat: add_hihat(b[0] * beat_dur, b[1])

    with wave.open(f'/Users/furkan/Desktop/musicapp/assets/{filename}', 'w') as f:
        f.setnchannels(1)
        f.setsampwidth(2)
        f.setframerate(sample_rate)
        
        for sample in audio:
            if lo_fi: # vinyl crackle and lowpass simulation very basic
                sample += random.uniform(-0.02, 0.02) 
            s = max(-1.0, min(1.0, sample))
            val = int(s * 32767)
            f.writeframesraw(struct.pack('<h', val))

# Pop (120 BPM) 4/4
generate_loop('beat_pop.wav', 120, 
    pattern_kick=[0, 2], 
    pattern_snare=[1, 3], 
    pattern_hihat=[(i * 0.5, False) for i in range(8)], duration_beats=4)

# Lo-Fi (85 BPM)
generate_loop('beat_lofi.wav', 85, 
    pattern_kick=[0, 2.5], 
    pattern_snare=[1, 3], 
    pattern_hihat=[(i * 0.25, i%2==0) for i in range(16)], lo_fi=True, duration_beats=4)

# HipHop (95 BPM)
generate_loop('beat_hiphop.wav', 95, 
    pattern_kick=[0, 1.5, 2.75], 
    pattern_snare=[1, 3], 
    pattern_hihat=[(i * 0.5, False) for i in range(8)], duration_beats=4)

# Synthwave (110 BPM) Four on the floor
generate_loop('beat_synthwave.wav', 110, 
    pattern_kick=[0, 1, 2, 3], 
    pattern_snare=[1, 3], 
    pattern_hihat=[(i * 0.25, i%2!=0) for i in range(16)], duration_beats=4)

print("Generated 4 distinct beats.")
