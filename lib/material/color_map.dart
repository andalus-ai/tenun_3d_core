/// Predefined color maps for heatmaps.
enum ColorMap { viridis, plasma, inferno, magma, rainbow, coolwarm }

extension ColorMapExtension on ColorMap {
  /// Gets a color at position t (0.0 to 1.0) in this colormap.
  List<double> getColorAt(double t) {
    switch (this) {
      case ColorMap.viridis:
        return _viridis(t);
      case ColorMap.plasma:
        return _plasma(t);
      case ColorMap.inferno:
        return _inferno(t);
      case ColorMap.magma:
        return _magma(t);
      case ColorMap.rainbow:
        return _rainbow(t);
      case ColorMap.coolwarm:
        return _coolwarm(t);
    }
  }

  // Simplified color map approximations
  static List<double> _viridis(double t) {
    return [0.267 + t * 0.5, 0.0048 + t * 0.7, 0.329 + t * 0.3];
  }

  static List<double> _plasma(double t) {
    return [0.05 + t * 0.9, 0.0 + t * 0.5, 0.3 + t * 0.6];
  }

  static List<double> _inferno(double t) {
    return [0.0 + t * 0.8, t * 0.3, t * 0.2];
  }

  static List<double> _magma(double t) {
    return [0.0 + t * 0.7, 0.0 + t * 0.4, 0.2 + t * 0.6];
  }

  static List<double> _rainbow(double t) {
    return [t, (1.0 - (2.0 * (t - 0.5)).abs()).abs(), 1.0 - t];
  }

  static List<double> _coolwarm(double t) {
    return [t, 0.5, 1.0 - t];
  }
}
