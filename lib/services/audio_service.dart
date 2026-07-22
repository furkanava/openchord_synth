import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_soloud/flutter_soloud.dart';
import '../models/music_theory.dart';
import '../models/preset.dart';

enum PlayMode { chord, arpeggiator, strum }
enum DrumKit { pop, lofi, hiphop, synthwave }

class AudioService {
  AudioService._();
  static final AudioService instance = AudioService._();

  SoLoud? _soloud;
  bool _isInitialized = false;
  
  // Synth notes
  final List<AudioSource> _activeSources = [];
  final List<SoundHandle> _activeHandles = [];

  // Drum loops
  final Map<DrumKit, AudioSource> _drumSources = {};
  SoundHandle? _beatHandle;
  DrumKit _currentKit = DrumKit.pop;
  bool _isBeatPlaying = false;

  // Effects
  bool _reverbEnabled = false;
  double _filterFreq = 20000.0; // Max frequency (open filter)

  // Current State
  SynthPreset _currentPreset = PresetLibrary.presets[0];
  PlayMode _currentPlayMode = PlayMode.chord;
  double _volume = 0.7;

  // Arpeggiator / Strum Timers
  Timer? _arpTimer;

  bool get isInitialized => _isInitialized;
  double get volume => _volume;
  bool get reverbEnabled => _reverbEnabled;
  bool get isBeatPlaying => _isBeatPlaying;
  DrumKit get currentKit => _currentKit;
  PlayMode get currentPlayMode => _currentPlayMode;
  SynthPreset get currentPreset => _currentPreset;
  double get filterFreq => _filterFreq;

  Future<void> initialize() async {
    try {
      _soloud = SoLoud.instance;
      await _soloud!.init(
        bufferSize: 1024,
        sampleRate: 44100,
      );
      _isInitialized = true;
      debugPrint('AudioService: SoLoud engine initialized successfully');
      
      // Initialize Filters
      _soloud!.filters.biquadResonantFilter.activate();
      _soloud!.filters.biquadResonantFilter.type.value = 0; // LowPass
      _soloud!.filters.biquadResonantFilter.resonance.value = 2.0;
      _updateFilter();

      _loadBeats();
    } catch (e) {
      debugPrint('AudioService: Failed to initialize SoLoud: $e');
      _isInitialized = false;
    }
  }

  Future<void> _loadBeats() async {
    if (_soloud == null) return;
    
    final beats = {
      DrumKit.pop: 'beat_pop.wav',
      DrumKit.lofi: 'beat_lofi.wav',
      DrumKit.hiphop: 'beat_hiphop.wav',
      DrumKit.synthwave: 'beat_synthwave.wav',
    };

    for (var entry in beats.entries) {
      try {
        final ByteData data = await rootBundle.load('assets/${entry.value}');
        final buffer = data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
        final source = await _soloud!.loadMem(entry.value, buffer);
        _drumSources[entry.key] = source;
      } catch (e) {
        debugPrint('AudioService: Failed to load ${entry.value}: $e');
      }
    }
  }

  void setVolume(double vol) {
    _volume = vol.clamp(0.0, 1.0);
    for (final handle in _activeHandles) {
      _soloud?.setVolume(handle, _volume);
    }
    if (_beatHandle != null) {
      _soloud?.setVolume(_beatHandle!, _volume * 0.8);
    }
  }

  void setFilterFreq(double freq) {
    _filterFreq = freq.clamp(200.0, 20000.0);
    _updateFilter();
  }

  void _updateFilter() {
    if (_soloud == null) return;
    
    if (_currentPreset.enableLowPass) {
      _soloud!.filters.biquadResonantFilter.frequency.value = _filterFreq;
    } else {
      _soloud!.filters.biquadResonantFilter.frequency.value = 20000.0; // bypass effectively
    }
  }

  void setPreset(SynthPreset preset) {
    _currentPreset = preset;
    _updateFilter();
  }

  void setPlayMode(PlayMode mode) {
    _currentPlayMode = mode;
  }

  void setDrumKit(DrumKit kit) {
    _currentKit = kit;
    if (_isBeatPlaying) {
      // restart with new kit
      toggleBeat();
      toggleBeat();
    }
  }

  void toggleReverb() {
    _reverbEnabled = !_reverbEnabled;
    if (_soloud == null) return;
    
    if (_reverbEnabled) {
      _soloud!.filters.freeverbFilter.activate();
      _soloud!.filters.freeverbFilter.wet.value = 0.5;
      _soloud!.filters.freeverbFilter.roomSize.value = 0.8;
      _soloud!.filters.freeverbFilter.damp.value = 0.2;
    } else {
      _soloud!.filters.freeverbFilter.deactivate();
    }
  }

  void toggleBeat() async {
    if (_soloud == null || !_drumSources.containsKey(_currentKit)) return;
    
    if (_isBeatPlaying && _beatHandle != null) {
      _soloud!.stop(_beatHandle!);
      _beatHandle = null;
      _isBeatPlaying = false;
    } else {
      final source = _drumSources[_currentKit]!;
      _beatHandle = await _soloud!.play(source, looping: true, volume: _volume * 0.8);
      _isBeatPlaying = true;
    }
  }

  Future<void> playChord(Chord chord) async {
    fadeAndStopAll();

    if (!_isInitialized || _soloud == null) return;

    final frequencies = chord.frequencies;

    if (_currentPlayMode == PlayMode.chord) {
      _playFrequencies(frequencies);
    } else if (_currentPlayMode == PlayMode.strum) {
      _playStrum(frequencies);
    } else if (_currentPlayMode == PlayMode.arpeggiator) {
      _playArp(frequencies);
    }
  }

  Future<void> _playFrequencies(List<double> freqs) async {
    for (final freq in freqs) {
      await _playSingleNote(freq);
    }
  }

  Future<void> _playStrum(List<double> freqs) async {
    for (int i = 0; i < freqs.length; i++) {
      Timer(Duration(milliseconds: i * 50), () {
        _playSingleNote(freqs[i]);
      });
    }
  }

  void _playArp(List<double> freqs) {
    int index = 0;
    
    // Play first note immediately
    _playSingleNote(freqs[index]);
    index++;
    
    _arpTimer?.cancel();
    _arpTimer = Timer.periodic(const Duration(milliseconds: 150), (timer) {
      // Fade out previous note slightly to make it staccato
      if (_activeHandles.isNotEmpty) {
         final lastHandle = _activeHandles.last;
         _soloud?.fadeVolume(lastHandle, 0.0, const Duration(milliseconds: 100));
         _soloud?.scheduleStop(lastHandle, const Duration(milliseconds: 100));
      }
      
      _playSingleNote(freqs[index % freqs.length]);
      index++;
    });
  }

  Future<void> _playSingleNote(double freq) async {
    if (_soloud == null) return;
    try {
      final source = await _soloud!.loadWaveform(
        _currentPreset.waveform,
        _currentPreset.superWave,
        _currentPreset.superWaveScale,
        _currentPreset.superWaveDetune,
      );

      _soloud!.setWaveformFreq(source, freq);

      // Avoid clipping
      final noteVolume = _currentPlayMode == PlayMode.chord ? (_volume / 4.0) : _volume;
      
      final handle = await _soloud!.play(
        source,
        volume: noteVolume,
        pan: 0, 
      );

      _activeSources.add(source);
      _activeHandles.add(handle);
    } catch (e) {
      debugPrint('AudioService: Error playing frequency $freq: $e');
    }
  }

  void fadeAndStopAll() {
    _arpTimer?.cancel();
    if (!_isInitialized || _soloud == null) return;

    final fadeDuration = const Duration(milliseconds: 300);

    final handlesToFade = List<SoundHandle>.from(_activeHandles);
    final sourcesToDispose = List<AudioSource>.from(_activeSources);

    _activeHandles.clear();
    _activeSources.clear();

    for (final handle in handlesToFade) {
      try {
        _soloud!.fadeVolume(handle, 0.0, fadeDuration);
        _soloud!.scheduleStop(handle, fadeDuration);
      } catch (e) {}
    }

    Future.delayed(fadeDuration + const Duration(milliseconds: 50), () {
      for (final source in sourcesToDispose) {
        try {
          _soloud?.disposeSource(source);
        } catch (e) {}
      }
    });
  }

  void stopAllInstantly() {
    _arpTimer?.cancel();
    if (!_isInitialized || _soloud == null) return;
    
    for (final handle in _activeHandles) {
      _soloud!.stop(handle);
    }
    for (final source in _activeSources) {
      _soloud!.disposeSource(source);
    }
    
    _activeHandles.clear();
    _activeSources.clear();
    
    if (_beatHandle != null) {
      _soloud!.stop(_beatHandle!);
      _beatHandle = null;
      _isBeatPlaying = false;
    }
  }

  void dispose() {
    stopAllInstantly();
    for (final source in _drumSources.values) {
      _soloud?.disposeSource(source);
    }
    _soloud?.deinit();
  }
}
