import 'package:flutter_test/flutter_test.dart';
import '../../lite_3d_core/lib/camera/camera_spec.dart';

void main() {
  test('CameraPreset.isometric exists', () {
    expect(CameraSpec.isometric(), isA<CameraSpec>());
  });
}
