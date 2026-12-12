import 'package:lite_3d_core/lite_3d_core.dart';

import 'picker.dart';

/// Placeholder picker that always misses (for backends without picking support).
class NullPicker extends Picker {
  const NullPicker();

  @override
  PickResult pick(Ray ray, World world) {
    return PickResult.miss();
  }
}
