import 'package:flutter_soloud/flutter_soloud.dart';

class SynthPreset {
  final String name;
  final WaveForm waveform;
  final bool superWave;
  final double superWaveScale;
  final double superWaveDetune;
  final bool enableLowPass;

  const SynthPreset({
    required this.name,
    required this.waveform,
    this.superWave = false,
    this.superWaveScale = 0.0,
    this.superWaveDetune = 1.0,
    this.enableLowPass = false,
  });
}

class PresetLibrary {
  static const List<SynthPreset> presets = [
    SynthPreset(
      name: 'Pure Sine',
      waveform: WaveForm.sin,
    ),
    SynthPreset(
      name: 'Retro 8-Bit',
      waveform: WaveForm.square,
    ),
    SynthPreset(
      name: 'SuperSaw Lead',
      waveform: WaveForm.saw,
      superWave: true,
      superWaveScale: 0.25,
      superWaveDetune: 2.0,
    ),
    SynthPreset(
      name: 'Dreamy Pad',
      waveform: WaveForm.triangle,
      superWave: true,
      superWaveScale: 0.15,
      superWaveDetune: 0.8,
      enableLowPass: true,
    ),
    SynthPreset(
      name: 'Harsh Bass',
      waveform: WaveForm.saw,
      superWave: false,
      enableLowPass: true,
    ),
    SynthPreset(
      name: 'Fat Square',
      waveform: WaveForm.square,
      superWave: true,
      superWaveScale: 0.2,
      superWaveDetune: 1.5,
    ),
    SynthPreset(
      name: 'Glassy Bell',
      waveform: WaveForm.sin,
      superWave: true,
      superWaveScale: 0.1,
      superWaveDetune: 3.0,
    ),
    SynthPreset(
      name: 'Chiptune Pluck',
      waveform: WaveForm.square,
      superWave: false,
      enableLowPass: true,
    ),
    SynthPreset(
      name: 'Cinematic Brass',
      waveform: WaveForm.saw,
      superWave: true,
      superWaveScale: 0.3,
      superWaveDetune: 1.2,
      enableLowPass: true,
    ),
    SynthPreset(
      name: 'Lofi Keys',
      waveform: WaveForm.triangle,
      superWave: false,
      enableLowPass: true,
    ),
  ];
}
