import 'package:flutter_test/flutter_test.dart';
import 'package:openchord_synth/models/music_theory.dart';

void main() {
  group('NashvilleNumberSystem Music Theory Engine Tests', () {
    test('Calculates C Major scale notes correctly', () {
      final nashville = NashvilleNumberSystem(NoteName.C);
      final notes = nashville.scaleNotes;

      expect(notes[0], NoteName.C);
      expect(notes[1], NoteName.D);
      expect(notes[2], NoteName.E);
      expect(notes[3], NoteName.F);
      expect(notes[4], NoteName.G);
      expect(notes[5], NoteName.A);
      expect(notes[6], NoteName.B);
    });

    test('Calculates default diatonic chord types for degrees', () {
      final nashville = NashvilleNumberSystem(NoteName.C);

      expect(nashville.defaultChordType(1), ChordType.major);
      expect(nashville.defaultChordType(2), ChordType.minor);
      expect(nashville.defaultChordType(3), ChordType.minor);
      expect(nashville.defaultChordType(4), ChordType.major);
      expect(nashville.defaultChordType(5), ChordType.major);
      expect(nashville.defaultChordType(6), ChordType.minor);
      expect(nashville.defaultChordType(7), ChordType.diminished);
    });

    test('Generates correct chord frequencies for C Major (I degree)', () {
      final nashville = NashvilleNumberSystem(NoteName.C);
      final chord = nashville.getChord(1, octave: 4);

      expect(chord.frequencies.length, 3);
      // Middle C (C4) ~261.63 Hz
      expect(chord.frequencies[0], closeTo(261.63, 0.5));
    });
  });
}
