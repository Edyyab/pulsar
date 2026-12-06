# Pulsar

**Proof of humanity from your heartbeat.** Built at a hackathon in December 2026 by a team of three.

Pulsar is a native iOS app that checks that a living person is in front of the phone. It reads the **same heartbeat in two places at once**: from the face through the front camera (remote photoplethysmography, rPPG) and from a second source. Then it checks that the two signals come from one heart, beat by beat. A photo, a video or a deepfake shows no matching pulse, and someone else's finger has a different one.

## How it works

| Source | Signal |
|---|---|
| Face | front camera, Vision landmarks, skin pixels on forehead and cheeks, PBV pulse extraction |
| Finger mode | rear camera with the torch on, exposure controlled so the red channel does not saturate |
| Chest mode | microphone (heart sounds, 25–140 Hz) and accelerometer (seismocardiography) |
| Wearable mode | any Bluetooth LE heart-rate strap or watch (standard service `0x180D`, RR intervals) |

A 24-second scan adds random challenges that a replayed recording cannot answer: torch blinks or acoustic codes, and coloured screen flashes reflected by the skin. On the iPhone 14 Plus, a TrueDepth check rejects a phone screen held up to the camera (a flat screen has about 2 mm of relief, a real face more than 30 mm).

The decision is made from blocking checks: signal quality (SNR), face rate vs reference rate, waveform correlation, beat-to-beat alignment (coverage and delay spread), and challenge detection. A pass issues a short-lived signed token, and the app can sign a login proof with a key kept in the Secure Enclave. The web demo (a fictional bank) verifies it through a QR code.

## Repository

```
ios/
  PulseCore/   Swift package with all the signal processing and the decision, plus unit tests
  Pulsar/      SwiftUI app: capture (AVCaptureMultiCamSession, AVAudioEngine, CoreMotion, CoreBluetooth), UI
web/           demo website that verifies a proof from the phone (build.py inlines the QR libraries)
tools/         fake BLE heart-rate strap for macOS, used to test that Wearable mode rejects a fake
docs/          ANALYSIS.md: algorithm notes, bugs fixed and calibration results (Romanian, English summary at the end)
```

## Build

On a Mac with Xcode:

```sh
cd ios
xcodegen generate            # set DEVELOPMENT_TEAM in project.yml first
open Pulsar.xcodeproj
cd PulseCore && swift test   # algorithm tests
```

On Linux, with [xtool](https://github.com/xtool-org/xtool) and an iPhone connected over USB:

```sh
cd ios && xtool dev
```

To build the demo site: `python3 web/build.py`, then open `web/pulsar-demo.html`.

## Results

- Tested on an iPhone 14 Plus: both cameras at a stable 30 fps with the torch on.
- Thresholds were calibrated on real scans plus 154 impostor pairs built from them (face from one scan, finger from another, or shifted in time). All the impostors were rejected.
- On simulated data, 35–40 out of 40 real people are accepted, depending on noise, with at most 1 impostor out of 40.
- Limitation: the real-data calibration comes from one person on one phone. A real deployment needs more people and a server-issued nonce, since the token key in this demo is built into the app.

## Privacy

Everything runs on the device. No image, video or audio is saved or sent. Debug builds can save per-frame colour averages for calibration, never images.
