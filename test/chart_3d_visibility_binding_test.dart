import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tenun_3d_core/tenun_3d_core.dart';

void main() {
  group('Chart3DVisibilityBinding', () {
    test('combines host visibility and TickerMode gates', () {
      final visibility = ValueNotifier<bool>(true);
      final tickerMode = ValueNotifier<bool>(true);
      final changes = <bool>[];
      final binding = Chart3DVisibilityBinding(
        visibility: visibility,
        tickerMode: tickerMode,
        onChanged: changes.add,
      );

      expect(binding.isActive, isTrue);
      visibility.value = false;
      expect(binding.isActive, isFalse);
      tickerMode.value = false;
      visibility.value = true;
      expect(binding.isActive, isFalse);
      tickerMode.value = true;
      expect(binding.isActive, isTrue);
      expect(changes, [false, true]);

      binding.dispose();
      visibility.dispose();
      tickerMode.dispose();
    });

    test('disabled animation policy overrides open lifecycle gates', () {
      final visibility = ValueNotifier<bool>(true);
      final tickerMode = ValueNotifier<bool>(true);
      final changes = <bool>[];
      final binding = Chart3DVisibilityBinding(
        visibility: visibility,
        tickerMode: tickerMode,
        animationsEnabled: false,
        onChanged: changes.add,
      );

      expect(binding.isActive, isFalse);
      binding.update(
        visibility: visibility,
        tickerMode: tickerMode,
        animationsEnabled: true,
      );
      expect(binding.isActive, isTrue);
      expect(changes, [true]);

      binding.dispose();
      visibility.dispose();
      tickerMode.dispose();
    });

    test('rebinds listenables and detaches old listeners', () {
      final first = ValueNotifier<bool>(true);
      final second = ValueNotifier<bool>(false);
      final changes = <bool>[];
      final binding = Chart3DVisibilityBinding(
        visibility: first,
        onChanged: changes.add,
      );

      binding.update(
        visibility: second,
        tickerMode: null,
        animationsEnabled: true,
      );
      expect(binding.isActive, isFalse);
      first.value = false;
      expect(changes, [false]);
      second.value = true;
      expect(binding.isActive, isTrue);
      expect(changes, [false, true]);

      binding.dispose();
      second.value = false;
      expect(changes, [false, true]);
      first.dispose();
      second.dispose();
    });
  });
}
