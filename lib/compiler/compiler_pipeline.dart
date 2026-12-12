import 'package:lite_3d_core/lite_3d_core.dart';

import 'compiler_context.dart';
import 'compiler_pass.dart';
import 'pass/animation_pass.dart';
import 'pass/geometry_pass.dart';
import 'pass/layout_pass.dart';
import 'pass/material_pass.dart';
import 'pass/optimization_pass.dart';

/// Compiler pipeline that orchestrates multiple passes.
class CompilerPipeline {
  CompilerPipeline({List<CompilerPass>? passes}) : _passes = passes ?? const [];

  final List<CompilerPass> _passes;

  /// Adds a pass to the pipeline.
  void addPass(CompilerPass pass) {
    _passes.add(pass);
  }

  /// Executes all passes in order.
  Scene3D execute(Scene3D scene, CompileContext context) {
    for (final pass in _passes) {
      pass.execute(scene, context);
    }
    return scene;
  }

  /// Creates a default pipeline with standard passes.
  static CompilerPipeline createDefault() {
    return CompilerPipeline(
      passes: [
        const LayoutPass(),
        const GeometryPass(),
        const MaterialPass(),
        const AnimationPass(),
        const OptimizationPass(),
      ],
    );
  }
}
