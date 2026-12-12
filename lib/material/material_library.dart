import 'package:tenun_3d_core/material/material.dart';

/// Material library for managing collections of materials.
class MaterialLibrary {
  final Map<String, Material> _materials = {};

  /// Adds a material to the library.
  void add(String name, Material material) {
    _materials[name] = material;
  }

  /// Gets a material by name.
  Material? get(String name) {
    return _materials[name];
  }

  /// Gets or creates a material by name.
  Material getOrCreate(String name, Material Function() creator) {
    return _materials.putIfAbsent(name, creator);
  }

  /// Removes a material from the library.
  void remove(String name) {
    _materials.remove(name);
  }

  /// Clears all materials.
  void clear() {
    _materials.clear();
  }

  /// Lists all material names.
  Iterable<String> get names => _materials.keys;

  /// Gets all materials.
  Iterable<Material> get materials => _materials.values;
}
