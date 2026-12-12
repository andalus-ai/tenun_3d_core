import 'package:lite_3d_core/lite_3d_core.dart';

import 'compiler_context.dart';

/// Abstract base for compiler passes.
///
/// Compiler passes are modular transformation stages that can be
/// composed into a pipeline. Each pass operates on the scene and
/// context, allowing for separation of concerns.
abstract class CompilerPass {
  const CompilerPass();

  /// Executes this compiler pass.
  void execute(Scene3D scene, CompileContext context);
}
