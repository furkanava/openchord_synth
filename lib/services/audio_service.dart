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
  
  // Active synth handles & sources
  final List<AudioSource> _activeSources = [];
  final List<SoundHandle> _activeHandles = [];

  // Waveform AudioSource Voice Pool / Cache
  final Map<String, AudioSource> _sourcePool = {};

  // Drum loops
  final Map<DrumKit, AudioSource> _drumSources = {};
  SoundHandle? _beatHandle;
  DrumKit _currentKit = DrumKit.pop;
  bool _isBeatPlaying = false;

  // Effects
  bool _reverbEnabled = false;
  double _filterFreq = 20000.0;

  // Current State
  SynthPreset _currentPreset = PresetLibrary.presets[0];
  PlayMode _currentPlayMode = PlayMode.chord;
  double _volume = 0.7;

  // Timers
  Timer? _arpTimer;
  final List<Timer> _strumTimers = [];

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
      _soloud!.filters.biquadResonantFilter.frequency.value = 20000.0;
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
    await playChordWithContext(chord);
  }

  Future<void> playChordWithContext(
    Chord chord, {
    SynthPreset? preset,
    PlayMode? playMode,
  }) async {
    fadeAndStopAll();

    if (!_isInitialized || _soloud == null) return;

    final effectivePreset = preset ?? _currentPreset;
    final effectivePlayMode = playMode ?? _currentPlayMode;
    final frequencies = chord.frequencies;

    if (effectivePlayMode == PlayMode.chord) {
      _playFrequencies(frequencies, effectivePreset, effectivePlayMode);
    } else if (effectivePlayMode == PlayMode.strum) {
      _playStrum(frequencies, effectivePreset, effectivePlayMode);
    } else if (effectivePlayMode == PlayMode.arpeggiator) {
      _playArp(frequencies, effectivePreset, effectivePlayMode);
    }
  }

  Future<void> _playFrequencies(
    List<double> freqs,
    SynthPreset preset,
    PlayMode playMode,
  ) async {
    for (final freq in freqs) {
      await _playSingleNote(freq, preset, playMode);
    }
  }

  Future<void> _playStrum(
    List<double> freqs,
    SynthPreset preset,
    PlayMode playMode,
  ) async {
    for (int i = 0; i < freqs.length; i++) {
      final timer = Timer(Duration(milliseconds: i * 50), () {
        _playSingleNote(freqs[i], preset, playMode);
      });
      _strumTimers.add(timer);
    }
  }

  void _playArp(
    List<double> freqs,
    SynthPreset preset,
    PlayMode playMode,
  ) {
    int index = 0;
    
    _playSingleNote(freqs[index], preset, playMode);
    index++;
    
    _arpTimer?.cancel();
    _arpTimer = Timer.periodic(const Duration(milliseconds: 150), (timer) {
      if (_activeHandles.isNotEmpty) {
         final lastHandle = _activeHandles.last;
         _soloud?.fadeVolume(lastHandle, 0.0, const Duration(milliseconds: 100));
         _soloud?.scheduleStop(lastHandle, const Duration(milliseconds: 100));
      }
      
      _playSingleNote(freqs[index % freqs.length], preset, playMode);
      index++;
    });
  }

  /// Get or create cached AudioSource from Voice Pool
  Future<AudioSource?> _getOrCreateWaveformSource(SynthPreset preset) async {
    if (_soloud == null) return null;
    final poolKey = '${preset.waveform}_${preset.superWave}_${preset.superWaveScale}_${preset.superWaveDetune}';
    
    if (_sourcePool.containsKey(poolKey)) {
      return _sourcePool[poolKey];
    }
    
    try {
      final source = await _soloud!.loadWaveform(
        preset.waveform,
        preset.superWave,
        preset.superWaveScale,
        preset.superWaveDetune,
      );
      _sourcePool[poolKey] = source;
      return source;
    } catch (e) {
      debugPrint('AudioService: Error creating pooled waveform source: $e');
      return null;
    }
  }

  Future<void> _playSingleNote(
    double freq,
    SynthPreset preset,
    PlayMode playMode,
  ) async {
    if (_soloud == null) return;
    try {
      final source = await _getOrCreateWaveformSource(preset);
      if (source == null) return;

      _soloud!.setWaveformFreq(source, freq);

      final noteVolume = playMode == PlayMode.chord ? (_volume / 4.0) : _volume;
      
      final handle = await _soloud!.play(
        source,
        volume: noteVolume,
        pan: 0, 
      );

      _activeHandles.add(handle);
    } catch (e) {
      debugPrint('AudioService: Error playing frequency $freq: $e');
    }
  }

  void fadeAndStopAll() {
    _arpTimer?.cancel();
    _arpTimer = null;

    for (var timer in _strumTimers) {
      timer.cancel();
    }
    _strumTimers.clear();

    if (!_isInitialized || _soloud == null) return;

    final fadeDuration = const Duration(milliseconds: 300);
    final handlesToFade = List<SoundHandle>.from(_activeHandles);
    _activeHandles.clear();

    for (final handle in handlesToFade) {
      try {
        _soloud!.fadeVolume(handle, 0.0, fadeDuration);
        _soloud!.scheduleStop(handle, fadeDuration);
      } catch (e) {
        // Handle might already be stopped
      }
    }
  }

  void stopAllInstantly() {
    _arpTimer?.cancel();
    _arpTimer = null;

    for (var timer in _strumTimers) {
      timer.cancel();
    }
    _strumTimers.clear();

    if (!_isInitialized || _soloud == null) return;
    
    for (final handle in _activeHandles) {
      _soloud!.stop(handle);
    }
    _activeHandles.clear();
    
    if (_beatHandle != null) {
      _soloud!.stop(_beatHandle!);
      _beatHandle = null;
      _isBeatPlaying = false;
    }
  }

  void dispose() {
    stopAllInstantly();
    
    for (final source in _sourcePool.values) {
      _soloud?.disposeSource(source);
    }
    _sourcePool.clear();

    for (final source in _drumSources.values) {
      _soloud?.disposeSource(source);
    }
    _drumSources.clear();

    _soloud?.deinit();
  }
}
