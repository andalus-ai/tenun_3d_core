import 'render_settings.dart';
import 'theme_3d.dart';

/// Context passed through the compilation pipeline.
///
/// Contains all shared state and resources needed by compiler passes.
class CompileContext {
  const CompileContext({
    this.theme,
    this.geometryCache,
    this.renderSettings = const RenderSettings(),
  });

  final Theme3D? theme;
  final dynamic geometryCache;
  final RenderSettings renderSettings;

  CompileContext copyWith({
    Theme3D? theme,
    dynamic geometryCache,
    RenderSettings? renderSettings,
  }) {
    return CompileContext(
      theme: theme ?? this.theme,
      geometryCache: geometryCache ?? this.geometryCache,
      renderSettings: renderSettings ?? this.renderSettings,
    );
  }
}
