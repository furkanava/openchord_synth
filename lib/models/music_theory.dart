import 'dart:math';
import 'package:flutter/material.dart';

/// Musical note names with their semitone indices
enum NoteName {
  C('C', 0),
  Cs('C#', 1),
  D('D', 2),
  Ds('D#', 3),
  E('E', 4),
  F('F', 5),
  Fs('F#', 6),
  G('G', 7),
  Gs('G#', 8),
  A('A', 9),
  As('A#', 10),
  B('B', 11);

  const NoteName(this.displayName, this.semitoneIndex);
  final String displayName;
  final int semitoneIndex;
}

/// Chord types with their interval patterns and display info
enum ChordType {
  major('Maj', [0, 4, 7], Color(0xFF4A9EFF)),
  minor('Min', [0, 3, 7], Color(0xFF9B59B6)),
  diminished('Dim', [0, 3, 6], Color(0xFFE74C3C)),
  augmented('Aug', [0, 4, 8], Color(0xFFE67E22)),
  sus4('Sus4', [0, 5, 7], Color(0xFF1ABC9C)),
  sus2('Sus2', [0, 2, 7], Color(0xFF2ECC71)),
  flat5('♭5', [0, 4, 6], Color(0xFFFF6B9D)),
  major7('Maj7', [0, 4, 7, 11], Color(0xFF3498DB)),
  minor7('Min7', [0, 3, 7, 10], Color(0xFF8E44AD)),
  major9('Maj9', [0, 4, 7, 11, 14], Color(0xFF2980B9)),
  minor9('Min9', [0, 3, 7, 10, 14], Color(0xFF7D3C98)),
  dominant7('Dom7', [0, 4, 7, 10], Color(0xFFF39C12)),
  major6('Maj6', [0, 4, 7, 9], Color(0xFF00BCD4)),
  minor6('Min6', [0, 3, 7, 9], Color(0xFFAB47BC));

  const ChordType(this.displayName, this.intervals, this.color);
  final String displayName;
  final List<int> intervals;
  final Color color;
}

/// Chord inversions
enum Inversion {
  root('Root', 0),
  first('1st', 1),
  second('2nd', 2);

  const Inversion(this.displayName, this.index_);
  final String displayName;
  final int index_;
}

/// Represents a musical chord with all its properties
class Chord {
  final NoteName root;
  final ChordType type;
  final Inversion inversion;
  final int octave;

  const Chord({
    required this.root,
    required this.type,
    this.inversion = Inversion.root,
    this.octave = 4,
  });

  /// Display name like "C Maj7"
  String get name => '${root.displayName} ${type.displayName}';

  /// Full display name including inversion and octave
  String get fullName {
    final inv = inversion != Inversion.root ? ' (${inversion.displayName} inv)' : '';
    return '${root.displayName} ${type.displayName}$inv';
  }

  /// Calculate MIDI note numbers for this chord
  List<int> get midiNotes {
    final baseMidi = (octave + 1) * 12 + root.semitoneIndex;
    List<int> notes = type.intervals.map((interval) => baseMidi + interval).toList();

    // Apply inversion: move lowest note(s) up an octave
    switch (inversion) {
      case Inversion.root:
        break;
      case Inversion.first:
        if (notes.length >= 2) {
          notes[0] += 12;
          notes.sort();
        }
        break;
      case Inversion.second:
        if (notes.length >= 3) {
          notes[0] += 12;
          notes[1] += 12;
          notes.sort();
        }
        break;
    }

    return notes;
  }

  /// Convert MIDI notes to frequencies (Hz)
  List<double> get frequencies {
    return midiNotes.map((midi) => 440.0 * pow(2, (midi - 69) / 12.0)).toList();
  }
}

/// Nashville Number System for key-based chord mapping
class NashvilleNumberSystem {
  final NoteName key;

  NashvilleNumberSystem(this.key);

  /// Major scale intervals in semitones
  static const List<int> _majorScaleIntervals = [0, 2, 4, 5, 7, 9, 11];

  /// Roman numeral labels
  static const List<String> _romanNumerals = ['I', 'II', 'III', 'IV', 'V', 'VI', 'VII'];

  /// Default chord qualities for each scale degree in major key
  static const List<ChordType> _defaultChordTypes = [
    ChordType.major,      // I
    ChordType.minor,      // ii
    ChordType.minor,      // iii
    ChordType.major,      // IV
    ChordType.major,      // V
    ChordType.minor,      // vi
    ChordType.diminished, // vii°
  ];

  /// Get the 7 diatonic scale notes for this key
  List<NoteName> get scaleNotes {
    return _majorScaleIntervals.map((interval) {
      final noteIndex = (key.semitoneIndex + interval) % 12;
      return NoteName.values.firstWhere((n) => n.semitoneIndex == noteIndex);
    }).toList();
  }

  /// Get chord for a Nashville number degree (1-7)
  Chord getChord(
    int degree, {
    ChordType? type,
    Inversion inversion = Inversion.root,
    int octave = 4,
  }) {
    assert(degree >= 1 && degree <= 7, 'Degree must be between 1 and 7');
    final index = degree - 1;
    final noteRoot = scaleNotes[index];
    final chordType = type ?? _defaultChordTypes[index];

    return Chord(
      root: noteRoot,
      type: chordType,
      inversion: inversion,
      octave: octave,
    );
  }

  /// Get the default chord type for a scale degree
  ChordType defaultChordType(int degree) {
    assert(degree >= 1 && degree <= 7);
    return _defaultChordTypes[degree - 1];
  }

  /// Get Roman numeral label for degree
  String degreeLabel(int degree) {
    assert(degree >= 1 && degree <= 7);
    return _romanNumerals[degree - 1];
  }
}
