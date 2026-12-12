import 'package:lite_3d_core/lite_3d_core.dart';

import 'picker.dart';

/// Legend-based picker - uses metadata matching instead of raycasting.
/// This is the current fallback for model-viewer which doesn't expose
/// raycasting APIs.
class LegendPicker extends Picker {
  const LegendPicker({this.matchStrategy = MatchStrategy.nearest});

  /// Strategy for matching picks to entities.
  final MatchStrategy matchStrategy;

  @override
  PickResult pick(Ray ray, World world) {
    // This is a placeholder - actual implementation would need
    // screen-to-world mapping and legend correlation
    return PickResult.miss();
  }
}
