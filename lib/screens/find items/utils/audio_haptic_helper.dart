import 'dart:math' as math;
import 'dart:typed_data';
import 'package:flutter/services.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:vibration/vibration.dart';

class AudioHapticHelper {
  AudioHapticHelper._();

  static final AudioPlayer _audioPlayer = AudioPlayer();
  static Uint8List? _cachedChimeBytes;
  static Uint8List? _cachedScanBeepBytes;
  static Uint8List? _cachedUnmatchedAlertBytes;

  /// Synthesizes an industrial optical scanner confirmation chirp (1760Hz, 60ms).
  static Uint8List _generateScanBeepWav() {
    if (_cachedScanBeepBytes != null) return _cachedScanBeepBytes!;

    const int sampleRate = 22050;
    const double duration = 0.06; // 60ms
    final int totalSamples = (sampleRate * duration).round();
    final int subchunk2Size = totalSamples * 2;
    final int chunkSize = 36 + subchunk2Size;

    final ByteData byteData = ByteData(44 + subchunk2Size);

    // RIFF header
    byteData.setUint8(0, 0x52);
    byteData.setUint8(1, 0x49);
    byteData.setUint8(2, 0x46);
    byteData.setUint8(3, 0x46);
    byteData.setUint32(4, chunkSize, Endian.little);
    byteData.setUint8(8, 0x57);
    byteData.setUint8(9, 0x41);
    byteData.setUint8(10, 0x56);
    byteData.setUint8(11, 0x45);

    // fmt subchunk
    byteData.setUint8(12, 0x66);
    byteData.setUint8(13, 0x6D);
    byteData.setUint8(14, 0x74);
    byteData.setUint8(15, 0x20);
    byteData.setUint32(16, 16, Endian.little);
    byteData.setUint16(20, 1, Endian.little);
    byteData.setUint16(22, 1, Endian.little);
    byteData.setUint32(24, sampleRate, Endian.little);
    byteData.setUint32(28, sampleRate * 2, Endian.little);
    byteData.setUint16(32, 2, Endian.little);
    byteData.setUint16(34, 16, Endian.little);

    // data subchunk
    byteData.setUint8(36, 0x64);
    byteData.setUint8(37, 0x61);
    byteData.setUint8(38, 0x74);
    byteData.setUint8(39, 0x61);
    byteData.setUint32(40, subchunk2Size, Endian.little);

    int byteOffset = 44;
    for (int i = 0; i < totalSamples; i++) {
      double t = i / sampleRate;
      double decay = math.exp(-2.0 * (t / duration));
      double sampleValue = math.sin(2 * math.pi * 1760.0 * t) * 0.8 * decay;
      int sampleInt = (sampleValue * 32767).round().clamp(-32768, 32767);
      byteData.setInt16(byteOffset, sampleInt, Endian.little);
      byteOffset += 2;
    }

    _cachedScanBeepBytes = byteData.buffer.asUint8List();
    return _cachedScanBeepBytes!;
  }

  /// Synthesizes an error warning tone for unmatched items (440Hz -> 330Hz, 150ms).
  static Uint8List _generateUnmatchedAlertWav() {
    if (_cachedUnmatchedAlertBytes != null) return _cachedUnmatchedAlertBytes!;

    const int sampleRate = 22050;
    const double duration = 0.15; // 150ms
    final int totalSamples = (sampleRate * duration).round();
    final int subchunk2Size = totalSamples * 2;
    final int chunkSize = 36 + subchunk2Size;

    final ByteData byteData = ByteData(44 + subchunk2Size);

    byteData.setUint8(0, 0x52);
    byteData.setUint8(1, 0x49);
    byteData.setUint8(2, 0x46);
    byteData.setUint8(3, 0x46);
    byteData.setUint32(4, chunkSize, Endian.little);
    byteData.setUint8(8, 0x57);
    byteData.setUint8(9, 0x41);
    byteData.setUint8(10, 0x56);
    byteData.setUint8(11, 0x45);

    byteData.setUint8(12, 0x66);
    byteData.setUint8(13, 0x6D);
    byteData.setUint8(14, 0x74);
    byteData.setUint8(15, 0x20);
    byteData.setUint32(16, 16, Endian.little);
    byteData.setUint16(20, 1, Endian.little);
    byteData.setUint16(22, 1, Endian.little);
    byteData.setUint32(24, sampleRate, Endian.little);
    byteData.setUint32(28, sampleRate * 2, Endian.little);
    byteData.setUint16(32, 2, Endian.little);
    byteData.setUint16(34, 16, Endian.little);

    byteData.setUint8(36, 0x64);
    byteData.setUint8(37, 0x61);
    byteData.setUint8(38, 0x74);
    byteData.setUint8(39, 0x61);
    byteData.setUint32(40, subchunk2Size, Endian.little);

    int byteOffset = 44;
    final int half = totalSamples ~/ 2;
    for (int i = 0; i < totalSamples; i++) {
      double t = i / sampleRate;
      double freq = i < half ? 440.0 : 330.0;
      double decay = math.exp(-1.5 * (t / duration));
      double sampleValue = math.sin(2 * math.pi * freq * t) * 0.85 * decay;
      int sampleInt = (sampleValue * 32767).round().clamp(-32768, 32767);
      byteData.setInt16(byteOffset, sampleInt, Endian.little);
      byteOffset += 2;
    }

    _cachedUnmatchedAlertBytes = byteData.buffer.asUint8List();
    return _cachedUnmatchedAlertBytes!;
  }

  /// Synthesizes a crisp, high-quality success chime (880Hz -> 1320Hz ascending two-tone)
  /// as a 16-bit PCM mono WAV byte array in memory.
  static Uint8List _generateSuccessChimeWav() {
    if (_cachedChimeBytes != null) return _cachedChimeBytes!;

    const int sampleRate = 22050;
    const double tone1Duration = 0.08; // 80ms at 880Hz (A5)
    const double tone2Duration = 0.12; // 120ms at 1320Hz (E6)
    const double totalDuration = tone1Duration + tone2Duration;
    final int totalSamples = (sampleRate * totalDuration).round();
    final int subchunk2Size = totalSamples * 2; // 16-bit = 2 bytes per sample
    final int chunkSize = 36 + subchunk2Size;

    final ByteData byteData = ByteData(44 + subchunk2Size);

    // RIFF header
    byteData.setUint8(0, 0x52); // 'R'
    byteData.setUint8(1, 0x49); // 'I'
    byteData.setUint8(2, 0x46); // 'F'
    byteData.setUint8(3, 0x46); // 'F'
    byteData.setUint32(4, chunkSize, Endian.little);
    byteData.setUint8(8, 0x57); // 'W'
    byteData.setUint8(9, 0x41); // 'A'
    byteData.setUint8(10, 0x56); // 'V'
    byteData.setUint8(11, 0x45); // 'E'

    // fmt subchunk
    byteData.setUint8(12, 0x66); // 'f'
    byteData.setUint8(13, 0x6D); // 'm'
    byteData.setUint8(14, 0x74); // 't'
    byteData.setUint8(15, 0x20); // ' '
    byteData.setUint32(16, 16, Endian.little); // Subchunk1Size (16 for PCM)
    byteData.setUint16(20, 1, Endian.little); // AudioFormat (1 = PCM)
    byteData.setUint16(22, 1, Endian.little); // NumChannels (1 = Mono)
    byteData.setUint32(24, sampleRate, Endian.little); // SampleRate
    byteData.setUint32(28, sampleRate * 2, Endian.little); // ByteRate (SampleRate * NumChannels * BitsPerSample/8)
    byteData.setUint16(32, 2, Endian.little); // BlockAlign (NumChannels * BitsPerSample/8)
    byteData.setUint16(34, 16, Endian.little); // BitsPerSample

    // data subchunk
    byteData.setUint8(36, 0x64); // 'd'
    byteData.setUint8(37, 0x61); // 'a'
    byteData.setUint8(38, 0x74); // 't'
    byteData.setUint8(39, 0x61); // 'a'
    byteData.setUint32(40, subchunk2Size, Endian.little);

    // Generate samples
    final int tone1Samples = (sampleRate * tone1Duration).round();
    int byteOffset = 44;

    for (int i = 0; i < totalSamples; i++) {
      double t = i / sampleRate;
      double freq = (i < tone1Samples) ? 880.0 : 1320.0;
      double amp = 0.75;

      // Exponential fade out for smooth acoustic decay
      double decay = math.exp(-3.5 * (t / totalDuration));
      double sampleValue = math.sin(2 * math.pi * freq * t) * amp * decay;

      int sampleInt = (sampleValue * 32767).round().clamp(-32768, 32767);
      byteData.setInt16(byteOffset, sampleInt, Endian.little);
      byteOffset += 2;
    }

    _cachedChimeBytes = byteData.buffer.asUint8List();
    return _cachedChimeBytes!;
  }

  /// Triggers scan success beep sound (for any barcode detection).
  static Future<void> triggerScanBeep({bool playAudio = true}) async {
    try {
      HapticFeedback.selectionClick();
    } catch (_) {}

    if (playAudio) {
      try {
        final wavBytes = _generateScanBeepWav();
        await _audioPlayer.stop();
        await _audioPlayer.play(BytesSource(wavBytes));
      } catch (_) {
        SystemSound.play(SystemSoundType.click);
      }
    }
  }

  /// Triggers warning audio alert and haptic double-buzz for unmatched items.
  static Future<void> triggerUnmatchedFeedback({bool playAudio = true}) async {
    try {
      final hasVibrator = await Vibration.hasVibrator();
      if (hasVibrator == true) {
        await Vibration.vibrate(pattern: [0, 80, 50, 100]);
      } else {
        await HapticFeedback.heavyImpact();
      }
    } catch (_) {
      HapticFeedback.heavyImpact();
    }

    if (playAudio) {
      try {
        final wavBytes = _generateUnmatchedAlertWav();
        await _audioPlayer.stop();
        await _audioPlayer.play(BytesSource(wavBytes));
      } catch (_) {
        SystemSound.play(SystemSoundType.alert);
      }
    }
  }

  /// Triggers the success audio chime and industrial haptic vibration.
  static Future<void> triggerItemFoundFeedback({bool playAudio = true}) async {
    // 1. Vibration
    try {
      final hasVibrator = await Vibration.hasVibrator();
      if (hasVibrator == true) {
        await Vibration.vibrate(pattern: [0, 45, 35, 75]);
      } else {
        await HapticFeedback.heavyImpact();
      }
    } catch (_) {
      HapticFeedback.heavyImpact();
    }

    // 2. Success Chime Sound
    if (playAudio) {
      try {
        final wavBytes = _generateSuccessChimeWav();
        await _audioPlayer.stop();
        await _audioPlayer.play(BytesSource(wavBytes));
      } catch (_) {
        SystemSound.play(SystemSoundType.click);
      }
    }
  }

  static void dispose() {
    _audioPlayer.dispose();
  }
}

