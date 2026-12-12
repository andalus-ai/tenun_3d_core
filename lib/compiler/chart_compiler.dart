/// Chart compiler pipeline for converting chart specifications into 3D scenes.
///
/// Instead of widgets manually building Scene3D, the compiler provides a
/// reusable, testable, and optimizable pipeline that transforms chart specs
/// into fully-formed scenes through a series of compiler passes.
library;

import 'package:flutter/foundation.dart';
import 'package:lite_3d_core/lite_3d_core.dart';
import 'package:tenun_core/tenun_core.dart';

import 'compiler_context.dart';

/// Abstract base for chart compilers.
///
/// Each chart type (bar, pie, line, etc.) has its own compiler that
/// knows how to transform its specific config into a Scene3D.
abstract class ChartCompiler<T extends BaseChartConfig> {
  const ChartCompiler();

  /// Compiles a chart configuration into a Scene3D
  Scene3D compile(T config, CompileContext context);

  /// Creates the ground plane for the chart
  @protected
  Entity createGround({
    required Bounds bounds,
    required Material3D material,
    double thickness = 0.05,
  }) {
    final mesh = MeshBuilder.groundPlane(
      width: bounds.size.x + 0.2,
      depth: bounds.size.z + 0.2,
      thickness: thickness,
    );

    return Entity.create()
      ..addComponent(TransformComponent(position: Vec3(0, -thickness, 0)))
      ..addComponent(MeshComponent(mesh: mesh))
      ..addComponent(MaterialComponent(material: material))
      ..addComponent(TagComponent('ground'));
  }

  /// Creates a bar mesh with caching
  @protected
  MeshData getCachedBar(double width, double height, double depth) {
    final key = 'bar_${width}_${height}_$depth';
    return GeometryCache.shared.getOrCreate(
      key,
      () => MeshBuilder.cuboid(sizeX: width, sizeY: height, sizeZ: depth),
    );
  }

  /// Creates a sphere mesh with caching
  @protected
  MeshData getCachedSphere(double radius, {int stacks = 16, int slices = 24}) {
    final key = 'sphere_${radius}_${stacks}_$slices';
    return GeometryCache.shared.getOrCreate(
      key,
      () => MeshBuilder.sphere(radius: radius, stacks: stacks, slices: slices),
    );
  }

  /// Creates a pie slice mesh with caching
  @protected
  MeshData getCachedPieSlice({
    required double startAngleDeg,
    required double endAngleDeg,
    required double outerRadius,
    required double innerRadius,
    required double height,
    int segmentsPerFullCircle = 48,
  }) {
    final key =
        'pie_${startAngleDeg}_${endAngleDeg}_${outerRadius}_${innerRadius}_$height';
    return GeometryCache.shared.getOrCreate(
      key,
      () => MeshBuilder.pieSlice(
        startAngleDeg: startAngleDeg,
        endAngleDeg: endAngleDeg,
        outerRadius: outerRadius,
        innerRadius: innerRadius,
        height: height,
        segmentsPerFullCircle: segmentsPerFullCircle,
      ),
    );
  }

  /// Extracts numeric data from a series
  @protected
  List<double> extractData(Series series, int count) {
    final data = series.data ?? const [];
    return List.generate(
      count,
      (i) =>
          i < data.length && data[i] is num ? (data[i] as num).toDouble() : 0.0,
    );
  }

  /// Finds the max absolute value in data
  @protected
  double findMaxValue(List<Series> series) {
    var maxValue = 0.0;
    for (final s in series) {
      for (final v in (s.data ?? const [])) {
        if (v is num && v.abs() > maxValue) {
          maxValue = v.abs().toDouble();
        }
      }
    }
    return maxValue;
  }

  /// Creates a bounds from positions
  @protected
  Bounds createBoundsFromPositions(List<Vec3> positions, double height) {
    if (positions.isEmpty) {
      return const Bounds(min: Vec3.zero, max: Vec3.zero);
    }
    return Bounds.fromPoints([
      ...positions,
      ...positions.map((p) => Vec3(p.x, p.y + height, p.z)),
    ]);
  }
}
