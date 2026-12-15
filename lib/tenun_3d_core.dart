/// Tenun 3D Core - A lightweight 3D rendering engine for data visualization.
///
/// This package provides a complete 3D scene graph, mesh builders, glTF/GLB
/// export, camera abstractions, chart integration utilities, and a modular
/// rendering pipeline with backend independence.
library;

export 'compiler/index.dart';

// Hosting
export 'hosting/local_model_server.dart';

// Legend
export 'legend/chart_3d_legend.dart';

// Color utilities
export 'utils/color_scale.dart';

// Material system
export 'material/index.dart';

// Interaction system (picking, selection, tooltips)
export 'interaction/index.dart';

export "layout/index.dart";

// Animation lifecycle
export 'lifecycle/chart_3d_visibility_binding.dart';
