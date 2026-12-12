/// Base class for 3D theme configuration.
class Theme3D {
  const Theme3D({
    this.lightColor = const [1.0, 1.0, 1.0],
    this.ambientColor = const [0.5, 0.5, 0.5],
    this.backgroundColor = const [0.1, 0.1, 0.1, 1.0],
  });

  final List<double> lightColor;
  final List<double> ambientColor;
  final List<double> backgroundColor;
}
