import wave, struct, math, random

sample_rate = 44100
duration = 2.0 # 2 seconds = 4 beats at 120 BPM
num_samples = int(sample_rate * duration)

# 120 BPM -> 1 beat = 0.5s. 
# Kick at 0s and 1s
# Snare at 0.5s and 1.5s
# Hihat every 0.25s

audio = [0.0] * num_samples

def add_kick(start_time):
    start_samp = int(start_time * sample_rate)
    dur = 0.2
    for i in range(int(dur * sample_rate)):
        if start_samp + i >= num_samples: break
        t = i / sample_rate
        # Pitch drop from 150Hz to 50Hz
        freq = max(50, 150 - (100 * (t/dur)))
        env = math.exp(-t * 20)
        audio[start_samp + i] += math.sin(2 * math.pi * freq * t) * env * 0.8

def add_snare(start_time):
    start_samp = int(start_time * sample_rate)
    dur = 0.25
    for i in range(int(dur * sample_rate)):
        if start_samp + i >= num_samples: break
        t = i / sample_rate
        env = math.exp(-t * 15)
        # Noise + fundamental tone
        tone = math.sin(2 * math.pi * 200 * t) * 0.3
        noise = random.uniform(-1, 1) * 0.7
        audio[start_samp + i] += (tone + noise) * env * 0.6

def add_hihat(start_time):
    start_samp = int(start_time * sample_rate)
    dur = 0.05
    for i in range(int(dur * sample_rate)):
        if start_samp + i >= num_samples: break
        t = i / sample_rate
        env = math.exp(-t * 40)
        noise = random.uniform(-1, 1)
        audio[start_samp + i] += noise * env * 0.3

# Generate sequence
for beat in range(4):
    b_time = beat * 0.5
    if beat % 2 == 0:
        add_kick(b_time)
    else:
        add_snare(b_time)
    
    add_hihat(b_time)
    add_hihat(b_time + 0.25)

# Save to wav
with wave.open('/Users/furkan/Desktop/musicapp/assets/beat.wav', 'w') as f:
    f.setnchannels(1)
    f.setsampwidth(2)
    f.setframerate(sample_rate)
    for sample in audio:
        # soft clip
        s = max(-1.0, min(1.0, sample))
        val = int(s * 32767)
        f.writeframesraw(struct.pack('<h', val))
print("Beat generated!")
