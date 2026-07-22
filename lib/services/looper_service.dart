import 'dart:async';
import '../models/music_theory.dart';
import 'audio_service.dart';

enum LoopEventType { play, stop }

class LoopEvent {
  final Duration timestamp;
  final LoopEventType type;
  final Chord? chord;

  LoopEvent({
    required this.timestamp,
    required this.type,
    this.chord,
  });
}

/// Multi-track Looper Service
class LooperService {
  LooperService._();
  static final LooperService instance = LooperService._();

  static const int maxTracks = 4;
  
  bool _isRecording = false;
  bool _isPlaying = false;
  
  final List<List<LoopEvent>> _tracks = List.generate(maxTracks, (_) => []);
  int _activeTrack = 0; // The track currently being recorded to

  Stopwatch _stopwatch = Stopwatch();
  Duration _loopDuration = Duration.zero;
  
  // Playback state per track
  final List<Timer?> _playbackTimers = List.filled(maxTracks, null);
  final List<int> _playbackIndices = List.filled(maxTracks, 0);
  Stopwatch _playbackStopwatch = Stopwatch();

  bool get isRecording => _isRecording;
  bool get isPlaying => _isPlaying;
  int get activeTrack => _activeTrack;
  
  bool get hasAnyRecordings => _tracks.any((track) => track.isNotEmpty);
  bool hasRecordingOnTrack(int trackIndex) => _tracks[trackIndex].isNotEmpty;

  void setActiveTrack(int index) {
    if (index >= 0 && index < maxTracks) {
      _activeTrack = index;
    }
  }

  void clearTrack(int index) {
    if (index >= 0 && index < maxTracks) {
      _tracks[index].clear();
      // If we just cleared the only track, reset duration
      if (!hasAnyRecordings) {
        _loopDuration = Duration.zero;
        stopPlayback();
      }
    }
  }

  void toggleRecording() {
    if (_isRecording) {
      // Stop recording
      _isRecording = false;
      
      // If this is the FIRST track we recorded, it defines the master loop duration
      if (_loopDuration == Duration.zero || _activeTrack == 0) {
         _stopwatch.stop();
         _loopDuration = _stopwatch.elapsed;
      }
      
      if (hasAnyRecordings) {
        startPlayback();
      }
    } else {
      // Start recording on active track
      stopPlayback();
      _tracks[_activeTrack].clear();
      _isRecording = true;
      
      // Only reset stopwatch if we are recording track 0 (Master track)
      if (_activeTrack == 0) {
        _stopwatch.reset();
        _loopDuration = Duration.zero;
        _tracks.forEach((t) => t.clear()); // Clear all if master is overwritten
      } else {
        // We are overdubbing. Use the master loop duration
        _stopwatch.reset();
      }
      
      _stopwatch.start();
      
      // If overdubbing (track > 0), start playing other tracks simultaneously
      if (_activeTrack > 0 && hasAnyRecordings) {
         _startPlaybackSilently(); // Starts timers without toggling _isPlaying flag for UI
      }
    }
  }

  void togglePlayback() {
    if (_isRecording) return; 
    
    if (_isPlaying) {
      stopPlayback();
    } else if (hasAnyRecordings) {
      startPlayback();
    }
  }

  void startPlayback() {
    if (!hasAnyRecordings || _loopDuration == Duration.zero) return;
    _isPlaying = true;
    _startPlaybackSilently();
  }
  
  void _startPlaybackSilently() {
    _playbackStopwatch.reset();
    _playbackStopwatch.start();
    
    for (int i = 0; i < maxTracks; i++) {
      _playbackIndices[i] = 0;
      _scheduleNextEvent(i);
    }
  }

  void stopPlayback() {
    _isPlaying = false;
    for (int i = 0; i < maxTracks; i++) {
      _playbackTimers[i]?.cancel();
    }
    _playbackStopwatch.stop();
  }

  void _scheduleNextEvent(int trackIndex) {
    if (!_isPlaying && !_isRecording) return; // if overdubbing, we still schedule

    final track = _tracks[trackIndex];
    if (track.isEmpty) return;

    if (_playbackIndices[trackIndex] >= track.length) {
      // Track finished, wait for master loop duration to restart
      final remainingTime = _loopDuration - _playbackStopwatch.elapsed;
      if (remainingTime > Duration.zero) {
        _playbackTimers[trackIndex] = Timer(remainingTime, () {
          if (_isPlaying || _isRecording) {
             _playbackIndices[trackIndex] = 0;
             _playbackStopwatch.reset();
             _playbackStopwatch.start(); // This reset affects all tracks but they should all hit this roughly together
             _scheduleNextEvent(trackIndex);
          }
        });
      } else {
         if (_isPlaying || _isRecording) {
             _playbackIndices[trackIndex] = 0;
             _playbackStopwatch.reset();
             _playbackStopwatch.start();
             _scheduleNextEvent(trackIndex);
          }
      }
      return;
    }

    final event = track[_playbackIndices[trackIndex]];
    final delay = event.timestamp - _playbackStopwatch.elapsed;

    if (delay <= Duration.zero) {
      _executeEvent(event);
      _playbackIndices[trackIndex]++;
      _scheduleNextEvent(trackIndex);
    } else {
      _playbackTimers[trackIndex] = Timer(delay, () {
        if (!_isPlaying && !_isRecording) return;
        _executeEvent(event);
        _playbackIndices[trackIndex]++;
        _scheduleNextEvent(trackIndex);
      });
    }
  }

  void _executeEvent(LoopEvent event) {
    if (event.type == LoopEventType.play && event.chord != null) {
      // Note: In a real multi-track synth, we'd need multiple AudioService instances 
      // or a way to ensure polyphony across tracks. Our AudioService handles polyphony.
      AudioService.instance.playChord(event.chord!);
    } else if (event.type == LoopEventType.stop) {
      AudioService.instance.fadeAndStopAll();
    }
  }

  void recordPlayEvent(Chord chord) {
    if (!_isRecording) return;
    // Prevent recording past master loop duration if overdubbing
    if (_activeTrack > 0 && _stopwatch.elapsed > _loopDuration) return;
    
    _tracks[_activeTrack].add(LoopEvent(
      timestamp: _stopwatch.elapsed,
      type: LoopEventType.play,
      chord: chord,
    ));
  }

  void recordStopEvent() {
    if (!_isRecording) return;
    if (_activeTrack > 0 && _stopwatch.elapsed > _loopDuration) return;

    _tracks[_activeTrack].add(LoopEvent(
      timestamp: _stopwatch.elapsed,
      type: LoopEventType.stop,
    ));
  }
}
