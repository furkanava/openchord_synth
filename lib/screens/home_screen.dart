import 'package:flutter/material.dart';
import 'package:flutter_soloud/flutter_soloud.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/music_theory.dart';
import '../models/preset.dart';
import '../services/audio_service.dart';
import '../services/looper_service.dart';
import '../theme/app_theme.dart';
import '../widgets/chord_button.dart';
import '../widgets/speaker_grille.dart';
import '../widgets/oled_display.dart';
import '../widgets/func_button.dart';
import '../widgets/joystick.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // State
  NoteName _selectedKey = NoteName.C;
  int _selectedOctave = 4;
  Inversion _selectedInversion = Inversion.root;
  
  // Chord modification via joystick
  ChordType? _joystickChordType;
  int? _pressedDegree;

  late NashvilleNumberSystem _nashville;
  final AudioService _audio = AudioService.instance;
  final LooperService _looper = LooperService.instance;

  @override
  void initState() {
    super.initState();
    _nashville = NashvilleNumberSystem(_selectedKey);
  }

  @override
  void dispose() {
    _audio.stopAllInstantly();
    super.dispose();
  }

  ChordType _getEffectiveChordType(int degree) {
    return _joystickChordType ?? _nashville.defaultChordType(degree);
  }

  void _onJoystickChanged(ChordType? newType) {
    setState(() {
      _joystickChordType = newType;
    });

    if (_pressedDegree != null) {
      _playChord(_pressedDegree!);
    }
  }

  void _playChord(int degree) {
    final chordType = _getEffectiveChordType(degree);
    final chord = _nashville.getChord(
      degree,
      type: chordType,
      inversion: _selectedInversion,
      octave: _selectedOctave,
    );
    
    _looper.recordPlayEvent(
      chord,
      preset: _audio.currentPreset,
      playMode: _audio.currentPlayMode,
    );
    _audio.playChord(chord);
  }

  void _onChordPressed(int degree) {
    setState(() => _pressedDegree = degree);
    _playChord(degree);
  }

  void _onChordReleased() {
    setState(() => _pressedDegree = null);
    _looper.recordStopEvent();
    _audio.fadeAndStopAll(); 
  }

  String get _displayChordName {
    if (_pressedDegree == null) return 'READY';
    final chordType = _getEffectiveChordType(_pressedDegree!);
    final note = _nashville.scaleNotes[_pressedDegree! - 1];
    return '${note.displayName} ${chordType.displayName}';
  }

  String get _displayInfo {
    return 'Key: ${_selectedKey.displayName} | Oct: $_selectedOctave | Trk: ${_looper.activeTrack + 1}';
  }

  void _cyclePreset() {
    final presets = PresetLibrary.presets;
    final idx = presets.indexOf(_audio.currentPreset);
    final next = presets[(idx + 1) % presets.length];
    setState(() => _audio.setPreset(next));
  }
  
  void _cyclePlayMode() {
    final modes = PlayMode.values;
    final idx = modes.indexOf(_audio.currentPlayMode);
    final next = modes[(idx + 1) % modes.length];
    setState(() => _audio.setPlayMode(next));
  }
  
  void _cycleDrumKit() {
    final kits = DrumKit.values;
    final idx = kits.indexOf(_audio.currentKit);
    final next = kits[(idx + 1) % kits.length];
    setState(() => _audio.setDrumKit(next));
  }

  void _cycleKey() {
    final values = NoteName.values;
    final idx = values.indexOf(_selectedKey);
    final next = values[(idx + 1) % values.length];
    setState(() {
      _selectedKey = next;
      _nashville = NashvilleNumberSystem(next);
    });
  }

  void _cycleOctave() {
    final next = _selectedOctave >= 6 ? 2 : _selectedOctave + 1;
    setState(() => _selectedOctave = next);
  }

  void _cycleInversion() {
    final values = Inversion.values;
    final idx = values.indexOf(_selectedInversion);
    final next = values[(idx + 1) % values.length];
    setState(() => _selectedInversion = next);
  }
  
  void _cycleTrack() {
    setState(() {
      _looper.setActiveTrack((_looper.activeTrack + 1) % LooperService.maxTracks);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.screenBg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: _buildPhysicalDevice(context),
        ),
      ),
    );
  }

  Widget _buildPhysicalDevice(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            AppTheme.deviceObsidianTop,
            AppTheme.deviceObsidian,
            AppTheme.deviceObsidianBottom,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.deviceGlowBorder.withValues(alpha: 0.3), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.8),
            offset: const Offset(0, 14),
            blurRadius: 28,
            spreadRadius: 4,
          ),
          BoxShadow(
            color: AppTheme.deviceGlowBorder.withValues(alpha: 0.08),
            offset: const Offset(0, -1),
            blurRadius: 6,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Row(
            children: [
              // LEFT PANEL (Speaker, Volume, Filter, Joystick)
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SpectrumAnalyzer(
                      width: 80, 
                      height: 75, 
                      isPlaying: _pressedDegree != null || _looper.isPlaying || _audio.isBeatPlaying,
                    ),
                    
                    // Volume & Filter Controls
                    Column(
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.volume_up, color: AppTheme.textSecondary, size: 16),
                            SizedBox(
                              width: 80,
                              child: _buildSlider(_audio.volume, (v) => setState(() => _audio.setVolume(v))),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            const Icon(Icons.filter_alt, color: AppTheme.textSecondary, size: 16),
                            SizedBox(
                              width: 80,
                              child: _buildSlider(
                                (_audio.filterFreq - 200) / 19800, 
                                (v) => setState(() => _audio.setFilterFreq(200 + v * 19800)),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    
                    Padding(
                      padding: const EdgeInsets.only(left: 10, bottom: 5),
                      child: Joystick(
                        size: 90,
                        onDirectionChanged: _onJoystickChanged,
                      ),
                    ),
                  ],
                ),
              ),
              
              // RIGHT PANEL
              Expanded(
                flex: 5,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Top Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        OledDisplay(
                          line1: _displayChordName,
                          line2: _displayInfo,
                          line3: '${_audio.currentPreset.name.toUpperCase()} | ${_audio.currentPlayMode.name.toUpperCase()} | ${_audio.currentKit.name.toUpperCase()}',
                        ),
                        const SizedBox(width: 12),
                        
                        // FX / Looper Controls
                        _buildFXControls(),
                        
                        const SizedBox(width: 12),
                        
                        // Core Synth Controls
                        _buildSynthControls(),
                      ],
                    ),
                    
                    // Bottom Row (Pad Grid)
                    Expanded(
                      child: Align(
                        alignment: Alignment.bottomRight,
                        child: _buildPadGrid(),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildSlider(double value, ValueChanged<double> onChanged) {
    return SliderTheme(
      data: SliderThemeData(
        activeTrackColor: AppTheme.controlActive,
        inactiveTrackColor: AppTheme.controlBorder,
        thumbColor: AppTheme.controlActive,
        trackHeight: 3,
        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
        overlayShape: const RoundSliderOverlayShape(overlayRadius: 12),
      ),
      child: Slider(value: value.clamp(0.0, 1.0), onChanged: onChanged),
    );
  }

  Widget _buildFXControls() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Row(
            children: [
              FuncButton(
                color: _looper.isRecording 
                    ? Colors.red 
                    : (_looper.isPlaying ? Colors.green : Colors.grey[700]!),
                icon: _looper.isPlaying ? Icons.play_arrow : Icons.fiber_manual_record,
                isActive: _looper.isRecording || _looper.isPlaying,
                onTap: () {
                  setState(() {
                    if (_looper.hasAnyRecordings && !_looper.isRecording && !_looper.isPlaying) {
                      _looper.togglePlayback(); 
                    } else if (_looper.isPlaying) {
                      _looper.togglePlayback(); 
                    } else {
                      _looper.toggleRecording(); 
                    }
                  });
                },
                size: 28,
              ),
              const SizedBox(width: 4),
              FuncButton(
                color: Colors.blueAccent,
                icon: Icons.layers,
                isActive: _looper.hasRecordingOnTrack(_looper.activeTrack),
                onTap: _cycleTrack,
                size: 28,
              ),
              const SizedBox(width: 4),
              FuncButton(
                color: Colors.redAccent,
                icon: Icons.clear,
                isActive: false,
                onTap: () => setState(() => _looper.clearTrack(_looper.activeTrack)),
                size: 28,
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              FuncButton(
                color: Colors.orange,
                icon: Icons.album,
                isActive: _audio.isBeatPlaying,
                onTap: () => setState(() => _audio.toggleBeat()),
                size: 28,
              ),
              const SizedBox(width: 4),
              FuncButton(
                color: Colors.deepOrange,
                icon: Icons.library_music,
                isActive: false,
                onTap: _cycleDrumKit,
                size: 28,
              ),
              const SizedBox(width: 4),
              FuncButton(
                color: Colors.cyan,
                icon: Icons.waves,
                isActive: _audio.reverbEnabled,
                onTap: () => setState(() => _audio.toggleReverb()),
                size: 28,
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildSynthControls() {
    return Column(
      children: [
        Row(
          children: [
            FuncButton(
              color: AppTheme.funcGreen,
              icon: Icons.music_note,
              isActive: false,
              onTap: _cycleKey,
              size: 28,
            ),
            const SizedBox(width: 4),
            FuncButton(
              color: const Color(0xFF9B59B6),
              icon: Icons.unfold_more,
              isActive: false,
              onTap: _cycleOctave,
              size: 28,
            ),
          ],
        ),
        const SizedBox(height: 4),
        Row(
          children: [
             FuncButton(
              color: AppTheme.funcYellow,
              icon: Icons.piano,
              isActive: false,
              onTap: _cyclePreset,
              size: 28,
            ),
            const SizedBox(width: 4),
            FuncButton(
              color: Colors.pink,
              icon: Icons.auto_awesome,
              isActive: _audio.currentPlayMode != PlayMode.chord,
              onTap: _cyclePlayMode,
              size: 28,
            ),
          ],
        )
      ],
    );
  }

  Widget _buildPadGrid() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxPadHeight = (constraints.maxHeight - 12) / 2;
        final maxPadWidth = (constraints.maxWidth - 36) / 4; 
        
        final padW = maxPadWidth.clamp(40.0, 90.0);
        final padH = maxPadHeight.clamp(40.0, 80.0);
        
        final scaleNotes = _nashville.scaleNotes;

        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: List.generate(4, (i) {
                final degree = i + 1;
                final note = scaleNotes[i];
                final chordType = _getEffectiveChordType(degree);
                return Padding(
                  padding: EdgeInsets.only(left: i == 0 ? 0 : 12),
                  child: ChordPad(
                    label: _nashville.degreeLabel(degree),
                    subLabel: '${note.displayName}${chordType.displayName}',
                    isPressed: _pressedDegree == degree,
                    onPressed: () => _onChordPressed(degree),
                    onReleased: _onChordReleased,
                    width: padW,
                    height: padH,
                  ),
                );
              }),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: List.generate(3, (i) {
                final degree = i + 5;
                final note = scaleNotes[i + 4];
                final chordType = _getEffectiveChordType(degree);
                return Padding(
                  padding: EdgeInsets.only(left: i == 0 ? 0 : 12),
                  child: ChordPad(
                    label: _nashville.degreeLabel(degree),
                    subLabel: '${note.displayName}${chordType.displayName}',
                    isPressed: _pressedDegree == degree,
                    onPressed: () => _onChordPressed(degree),
                    onReleased: _onChordReleased,
                    width: padW,
                    height: padH,
                  ),
                );
              }),
            ),
          ],
        );
      }
    );
  }
}
