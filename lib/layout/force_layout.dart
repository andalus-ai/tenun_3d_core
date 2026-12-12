import 'dart:math' as math;

import 'package:lite_3d_core/lite_3d_core.dart';
import 'layout_engine.dart';

/// Force-directed layout for network/graph data.
class ForceLayout extends LayoutEngine {
  const ForceLayout({
    this.repulsion = 100.0,
    this.attraction = 0.01,
    this.damping = 0.85,
    this.iterations = 50,
    this.initialRadius = 1.0,
  });

  /// Repulsion force between nodes.
  final double repulsion;

  /// Attraction force along edges.
  final double attraction;

  /// Velocity damping per iteration.
  final double damping;

  /// Number of simulation iterations.
  final int iterations;

  /// Initial radius for random placement.
  final double initialRadius;

  @override
  List<(Vec3, Map<String, dynamic>)> computeLayout(
    List<Map<String, dynamic>> data,
    LayoutContext context,
  ) {
    // Simplified force-directed layout
    final results = <(Vec3, Map<String, dynamic>)>[];
    final rng = math.Random(42); // Deterministic for reproducibility

    // Initialize positions randomly on a circle
    final positions = data.map((item) {
      final angle = rng.nextDouble() * 2 * math.pi;
      final r = rng.nextDouble() * initialRadius;
      return Vec3(math.cos(angle) * r, 0, math.sin(angle) * r);
    }).toList();

    final velocities = List.generate(data.length, (_) => Vec3.zero);

    // Run simulation
    for (var iter = 0; iter < iterations; iter++) {
      // Apply forces
      for (var i = 0; i < data.length; i++) {
        var force = Vec3.zero;

        // Repulsion from all other nodes
        for (var j = 0; j < data.length; j++) {
          if (i == j) continue;
          final delta = positions[i] - positions[j];
          final distSq = delta.dot(delta) + 0.01; // Avoid division by zero
          final dist = math.sqrt(distSq);
          force = force + delta * (repulsion / distSq / dist);
        }

        velocities[i] = (velocities[i] + force) * damping;
        positions[i] = positions[i] + velocities[i];
      }
    }

    // Build results
    for (var i = 0; i < data.length; i++) {
      results.add((positions[i], {'value': data[i]['value'], 'index': i}));
    }

    return results;
  }
}
