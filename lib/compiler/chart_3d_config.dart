// lib/src/chart/base/chart_3d_config.dart
import 'package:lite_3d_core/lite_3d_core.dart';
import 'package:tenun_core/tenun_core.dart';

/// Base class for all 3D chart configs with camera support
abstract class Chart3DConfig extends BaseChartConfig {
  Chart3DConfig({
    required super.type,
    required super.series,
    super.title,
    super.legend,
    CameraSpec? camera,
    this.autoRotate = false,
    this.entranceAnimation = true,
  }) : camera = camera ?? CameraSpec.perspective();

  /// The camera configuration for this chart
  final CameraSpec camera;
  final bool autoRotate;
  final bool entranceAnimation;

  /// Gets the legend entries for this chart
  List<String> get legendEntries;

  /// Gets the legend colors for this chart
  List<List<double>> get legendColors;
}
