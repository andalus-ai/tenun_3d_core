/// Render settings for controlling scene generation.
class RenderSettings {
  const RenderSettings({
    this.enableAnimations = true,
    this.enableShadows = true,
    this.lodEnabled = false,
    this.instancingEnabled = false,
    this.maxLOD = 3,
  });

  final bool enableAnimations;
  final bool enableShadows;
  final bool lodEnabled;
  final bool instancingEnabled;
  final int maxLOD;
}
