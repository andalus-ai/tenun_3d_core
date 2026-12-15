import 'package:flutter/foundation.dart';

/// Combines host visibility, Flutter's [TickerMode], and the chart's
/// animation policy into one lifecycle signal for 3D viewer controllers.
///
/// The binding does not own or dispose any supplied listenable. It also does
/// not own the viewer/controller: the renderer reacts to [isActive] through
/// [onChanged] (for example, by pausing/resuming model animation and rotation).
///
/// A null visibility or ticker-mode listenable means that gate is open. This
/// keeps the helper optional for simple embeds and non-widget consumers.
class Chart3DVisibilityBinding {
  Chart3DVisibilityBinding({
    ValueListenable<bool>? visibility,
    ValueListenable<bool>? tickerMode,
    bool animationsEnabled = true,
    required ValueChanged<bool> onChanged,
  }) : _visibility = visibility,
       _tickerMode = tickerMode,
       _animationsEnabled = animationsEnabled,
       _onChanged = onChanged {
    _visibility?.addListener(_handleChanged);
    _tickerMode?.addListener(_handleChanged);
    _isActive = _resolve();
  }

  ValueListenable<bool>? _visibility;
  ValueListenable<bool>? _tickerMode;
  bool _animationsEnabled;
  final ValueChanged<bool> _onChanged;
  late bool _isActive;
  bool _disposed = false;

  /// Whether animations are currently allowed to run.
  bool get isActive => _isActive;

  /// Rebinds all inputs. The caller retains ownership of the listenables.
  void update({
    required ValueListenable<bool>? visibility,
    required ValueListenable<bool>? tickerMode,
    required bool animationsEnabled,
  }) {
    if (_disposed) return;

    if (!identical(_visibility, visibility)) {
      _visibility?.removeListener(_handleChanged);
      _visibility = visibility;
      _visibility?.addListener(_handleChanged);
    }
    if (!identical(_tickerMode, tickerMode)) {
      _tickerMode?.removeListener(_handleChanged);
      _tickerMode = tickerMode;
      _tickerMode?.addListener(_handleChanged);
    }
    _animationsEnabled = animationsEnabled;
    _handleChanged();
  }

  bool _resolve() =>
      _animationsEnabled &&
      (_visibility?.value ?? true) &&
      (_tickerMode?.value ?? true);

  void _handleChanged() {
    if (_disposed) return;
    final next = _resolve();
    if (next == _isActive) return;
    _isActive = next;
    _onChanged(next);
  }

  /// Detaches listeners. Supplied listenables remain owned by their caller.
  void dispose() {
    if (_disposed) return;
    _disposed = true;
    _visibility?.removeListener(_handleChanged);
    _tickerMode?.removeListener(_handleChanged);
    _visibility = null;
    _tickerMode = null;
  }
}
